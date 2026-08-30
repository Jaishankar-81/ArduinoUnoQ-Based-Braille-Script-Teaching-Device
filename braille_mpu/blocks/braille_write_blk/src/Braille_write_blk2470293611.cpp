#include "Braille_write_blk2470293611.h"
#include "simcode.h"
#include <string>
#include "simcode.h"
#include "math.h"
#include "sim_helper.h"
#include "sim_mm.h"
#include "sim_string.h"

Braille_write_blk2470293611::Braille_write_blk2470293611(){
	//add your constructor code here
}

Braille_write_blk2470293611::~Braille_write_blk2470293611(){
	//add your destructor code here
}

void Braille_write_blk2470293611::Initialize(const volatile BLOCK_CONSTRUCTOR_PARAM_STRUCT *arg){
	//this method is called once before calling PreRun(..) method.
	m_prerun_count = 0;
    m_prev_txt[0] = 0;
    m_rec_en_timeout = 0;
	//add your initialization code here...
    InitScript();
}

void Braille_write_blk2470293611::PreRun(const volatile GLOBAL_PRERUN_PARAM_STRUCT *arg, _INT32 *in_txt_aud, _BYTE *in_audio, _BYTE *in_txt, _BYTE *in_pins, _BYTE *out_dots, _INT32 *out_rec){
	//this method is called twice before starting the simulation.
	if(m_prerun_count++ != 1) return;
	//add your pre-run code here...
    for(int i=0; i<6; ++i)
        out_dots[i] = 0;
    *out_rec = 0;
}

void Braille_write_blk2470293611::Run(const volatile GLOBAL_RUN_PARAM_STRUCT *arg, _INT32 *in_txt_aud, _BYTE *in_audio, _BYTE *in_txt, _BYTE *in_pins, _BYTE *out_dots, _INT32 *out_rec){
	//add your run code here. this method is called once every (or multiples of) simulation time step.
    //to start and stop audio capture when the switch is kept in audio mode
    if(*in_txt_aud > 0)//in audio mode
    {
        if(in_pins[0] > 0)
        {
            //get ready for next. reset dots.
            //turn off all solenoids. we cannot use audio detection for reset as the solenoids are making noise.
            for(int i=0; i<6; ++i)
                out_dots[i] = 0;
            //user has to press to atleast two seconds to activate audio detection
            //< 2 seconds pulse is used to reset solenoids
            if(m_rec_en_timeout == 0)
            {
                m_rec_en_timeout = arg->rt_clk_tick;
            }
            else
            {
                if((m_rec_en_timeout > 0) && ((arg->rt_clk_tick-m_rec_en_timeout) > 2000000))
                    *out_rec = 1;
            }
        }
        else
        {
            *out_rec = 0;
            m_rec_en_timeout = 0;
        }
    }
    else
    {
        *out_rec = 0;
    }
    //check for text change
    if(IsTextChanged(in_txt, in_audio, *in_txt_aud))
    {
        //text changed get alphabet from it
        if(m_user_alphabet.size() > 1)//could be 'reset'
        {
            //reset dots
            for(int i=0; i<6; ++i)
                out_dots[i] = 0;
        }
        else if(m_user_alphabet.size() == 1)//get letter
        {
            int idx = m_user_alphabet.at(0)-97;//97 is ascii of 'a'
            if((idx < 0) || (idx > 25))
            {
                char error[512];
                snprintf(error, 512, "Letter index %d out of range. Valid range is 0 to 25", idx);
                Sim_DisplayMsg(error, SIM_MSG_TYPE_WARNING, 0, 0);
            }
            //send alphabet braille code
            for(int i=0; i<6; ++i)
                out_dots[i] = m_script[idx][i];
        }
    }
}

void Braille_write_blk2470293611::PostRun(const volatile GLOBAL_POSTRUN_PARAM_STRUCT *arg, _INT32 *in_txt_aud, _BYTE *in_audio, _BYTE *in_txt, _BYTE *in_pins, _BYTE *out_dots, _INT32 *out_rec){
	//this method is called once after simulation is stopped and just before calling the class's destructor.
	//add your post-run code here...
}

bool Braille_write_blk2470293611::IsTextChanged(_BYTE *in_txt, _BYTE *in_audio_txt, _INT32 in_sel)
{
    char *in_str = (char*)in_txt;//from input text
    if(in_sel == 1)//from audio
        in_str = (char*)in_audio_txt;
    if(in_str[0] == 0)
        return false;
    char cur_txt[256];
    SimString::CopyString(cur_txt, 256, in_str);
    SimString::ToLower(cur_txt);
    int in_txt_len = strlen(cur_txt);
    int prev_txt_len = strlen(m_prev_txt);
    //if same as previous, return
    if(SimString::CompareStrings(cur_txt, in_txt_len, m_prev_txt, prev_txt_len) == 0)
        return false;
    SimString::CopyString(m_prev_txt, 256, cur_txt, in_txt_len);
    //
    char error[512];
    snprintf(error, 512, "New text: %s", cur_txt);
    Sim_DisplayMsg(error, SIM_MSG_TYPE_INFO, 0, 0);
    //
    char result_txt[256]={0};//must
    //search for common words like stop, clear etc.
    if(SimString::GetSubStrIndex("stop", 4, cur_txt, in_txt_len) > -1)
        SimString::CopyString(result_txt, 256, "reset");
    else if(SimString::GetSubStrIndex("reset", 5, cur_txt, in_txt_len) > -1)
        SimString::CopyString(result_txt, 256, "reset");
    else if(SimString::GetSubStrIndex("clear", 5, cur_txt, in_txt_len) > -1)
        SimString::CopyString(result_txt, 256, "reset");
    else
        ProcessTextEnglish((in_sel==1)?true:false, cur_txt, in_txt_len, result_txt);
    if(result_txt[0] != 0)
        m_user_alphabet = std::string((char*)result_txt);
    //check change in alphabet. dont trim, may consists white characters which are required.
    if(m_user_alphabet.size() < 1)
        return false;
    if(1)
    {
        char error[512];
        snprintf(error, 512, "Processed text: %s", m_user_alphabet.data());
        Sim_DisplayMsg(error, SIM_MSG_TYPE_INFO, 0, 0);
    }
    return true;
}

void Braille_write_blk2470293611::ProcessTextEnglish(bool from_voice, char *in_txt, int in_txt_len, char *out_txt)
{
    int idx = -1;
    if(from_voice)
    {
        //if from voice, search for 'letter' or 'alphabet'
        idx = SimString::GetSubStrIndex("let", 3, in_txt, in_txt_len);
        if(idx < 0)
        {
            idx = SimString::GetSubStrIndex("lat", 3, in_txt, in_txt_len);
            if(idx < 0)
            {
                idx = SimString::GetSubStrIndex("alpha", 5, in_txt, in_txt_len);
                if(idx < 0)
                    return;
            }
        }
    }
    else
    {
        //else, search for 'write' or 'draw' or 'show'
        idx = SimString::GetSubStrIndex("write", 5, in_txt, in_txt_len);
        if(idx < 0)
        {
            idx = SimString::GetSubStrIndex("draw", 4, in_txt, in_txt_len);
            if(idx < 0)
            {
                idx = SimString::GetSubStrIndex("show", 4, in_txt, in_txt_len);
                if(idx < 0)
                    return;
            }
        }
    }
    //loop till we get white space
    while(1)
    {
        if(idx >= in_txt_len)
            return;
        if(in_txt[idx] == ' ')
            break;
        idx++;
    }
    //loop till we get lower alphabets
    while(1)
    {
        if(idx >= in_txt_len)
            return;
        if(in_txt[idx] > 96 && in_txt[idx] < 123)
            break;
        idx++;
    }
    //got it. check for special words that nearly matches with alphabet pronunciations.
    int aidx = idx;
    const int len1 = in_txt_len-idx;
    idx = SimString::GetSubStrIndex("see", 3, &in_txt[aidx], len1);
    if(idx > -1)
    {
        out_txt[0] = 'c';
        return;
    }
    idx = SimString::GetSubStrIndex("sea", 3, &in_txt[aidx], len1);
    if(idx > -1)
    {
        out_txt[0] = 'c';
        return;
    }
    idx = SimString::GetSubStrIndex("yes", 3, &in_txt[aidx], len1);
    if(idx > -1)
    {
        out_txt[0] = 's';
        return;
    }
    idx = SimString::GetSubStrIndex("why", 3, &in_txt[aidx], len1);
    if(idx > -1)
    {
        out_txt[0] = 'y';
        return;
    }
    idx = SimString::GetSubStrIndex("axe", 3, &in_txt[aidx], len1);
    if(idx > -1)
    {
        out_txt[0] = 'x';
        return;
    }
    idx = SimString::GetSubStrIndex("are", 3, &in_txt[aidx], len1);
    if(idx > -1)
    {
        out_txt[0] = 'r';
        return;
    }
    //output first alphabet in the aidx
    out_txt[0] = in_txt[aidx];
}

void Braille_write_blk2470293611::InitScript()
{
    //braille script consist of dots are numbered from top to bottom.
    //the left column is numbered 0, 1, 2 and the right column is numbered 3, 4, 5
    int sc[26][6] = {
        {1,0,0,0,0,0},  // a
        {1,1,0,0,0,0},  // b
        {1,0,0,1,0,0},  // c
        {1,0,0,1,1,0},  // d
        {1,0,0,0,1,0},  // e
        {1,1,0,1,0,0},  // f
        {1,1,0,1,1,0},  // g
        {1,1,0,0,1,0},  // h
        {0,0,1,0,1,0},  // i
        {0,1,0,1,1,0},  // j
        {1,0,1,0,0,0},  // k
        {1,1,1,0,0,0},  // l
        {1,0,1,1,0,0},  // m
        {1,0,1,1,1,0},  // n
        {1,0,1,0,1,0},  // o
        {1,1,1,1,0,0},  // p
        {1,1,1,1,1,0},  // q
        {1,1,1,0,1,0},  // r
        {0,1,1,1,0,0},  // s
        {0,1,1,1,1,0},  // t
        {1,0,1,0,0,1},  // u
        {1,1,1,0,0,1},  // v
        {0,1,0,1,1,1},  // w
        {1,0,1,1,0,1},  // x
        {1,0,1,1,1,1},  // y
        {1,0,1,0,1,1}   // z
    };
    for(int i=0; i<26; ++i)
        for(int j=0; j<6; ++j)
            m_script[i][j] = sc[i][j];
}
