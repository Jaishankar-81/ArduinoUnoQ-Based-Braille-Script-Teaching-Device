#include "Braille_test_blk2172786367.h"
#include "simcode.h"
#include "sim_helper.h"
#include "sim_mm.h"
#include "sim_string.h"
#include <thread>
#include <chrono>

static _INT32 GenRandomNumber(_INT32 min, _INT32 max)
{
    _INT32 byte = micros() & 0x1f; //0x1f = 31
    return MapRangeT((_INT32)byte, max, min, (_INT32)31, (_INT32)0);
}

Braille_test_blk2172786367::Braille_test_blk2172786367(){
	//add your constructor code here
}

Braille_test_blk2172786367::~Braille_test_blk2172786367(){
	//add your destructor code here
}

void Braille_test_blk2172786367::Initialize(const volatile BLOCK_CONSTRUCTOR_PARAM_STRUCT *arg){
	//this method is called once before calling PreRun(..) method.
	m_prerun_count = 0;
	//add your initialization code here...
    InitScript();
}

void Braille_test_blk2172786367::PreRun(const volatile GLOBAL_PRERUN_PARAM_STRUCT *arg, _BYTE *in_pins, _BYTE *out_txt, _BYTE *out_txt_led, _INT32 *out_en){
	//this method is called twice before starting the simulation.
	if(m_prerun_count++ != 1) return;
	//add your pre-run code here...
	//
    in_timeout *= 1000000;//to micro-seconds
    *out_en = -1;
    Reset();
    //
    snprintf((char*)out_txt, 256, "Hello, welcome to braille project.");
    snprintf((char*)out_txt_led, 24, "   Hello, welcome...");
}

void Braille_test_blk2172786367::Run(const volatile GLOBAL_RUN_PARAM_STRUCT *arg, _BYTE *in_pins, _BYTE *out_txt, _BYTE *out_txt_led, _INT32 *out_en){
	//add your run code here. this method is called once every (or multiples of) simulation time step.
    if(*out_en < 0)//first time, enable to say welcome
        *out_en = 2;
    else if(*out_en > 0)
        *out_en -= 1;
    //check pins. use else if.
    //[0] is for teach. disable check in this mode. reset internal states.
    if(in_pins[0] > 0)
    {
        Reset();
        snprintf((char*)out_txt_led, 24, "   ");
    }
    else if(in_pins[1] != m_prev_pins_state[1])//[1] for test mode
    {
        if(in_pins[1] > 0 && m_prev_pins_state[1] == 0)
        {
            if(m_check_enabled)//if already running. reset.
            {
                Reset();
                snprintf((char*)out_txt, 256, "Resetting internal states of test block.");
                snprintf((char*)out_txt_led, 24, "  Resetting...");
                *out_en = 2;//set 1 to speak
            }
            else
            {
                //check mode start. generate random letter.
                char letter = GenRandomNumber(0, 25);
                //check bounds
                if(letter < 0)
                    letter = 0;
                else if(letter > 25)
                    letter = 25;
                letter += 65;//convert to capital letter (dont go for small letter)
                //
                snprintf((char*)out_txt, 256, "Please write alphabet, %c", letter);//make text tts friendly
                snprintf((char*)out_txt_led, 24, "  %c", letter);
                *out_en = 2;//set 1 to speak
                //
                m_test_letter = letter;
                m_check_enabled = 1;
                m_check_state_timeout = arg->rt_clk_tick;//start timer for checking
            }
        }
        m_prev_pins_state[1] = in_pins[1];
    }
    //
    //check buttons. wait till timeout after each button is pressed.
    if(m_check_enabled)
    {
        //check from pin 2
        for(int i=2; i<8; ++i)
        {
            if(in_pins[i] != m_prev_pins_state[i])
            {
                if(in_pins[i] > 0)
                    m_user_code[i] = in_pins[i];
                m_prev_pins_state[i] = in_pins[i];
                m_check_state_timeout = arg->rt_clk_tick;//reset timer for next button
            }
        }
        if((m_check_state_timeout > 0) && ((arg->rt_clk_tick-m_check_state_timeout) > in_timeout))
        {
            //timeout. validate the code.
            int idx = -1;
            for(int i=0; i<26; ++i)
            {
                bool found = true;
                for(int j=0; j<6; ++j)
                {
                    if(m_user_code[j+2] != m_script[i][j])
                    {
                        found = false;
                        break;
                    }
                }
                if(found)
                {
                    idx = i;
                    break;
                }
            }//for i
            if(idx > -1)
            {
                char user_letter = idx + 65;
                if(user_letter == m_test_letter)
                {
                    snprintf((char*)out_txt, 256, "Written code for letter %c is correct.", user_letter);
                    snprintf((char*)out_txt_led, 24, "  %c is correct", user_letter);
                }
                else
                {
                    snprintf((char*)out_txt, 256, "Written code is wrong. You have written %c instead of %c.", user_letter, m_test_letter);
                    snprintf((char*)out_txt_led, 24, "  %c is wrong", user_letter);
                }
                *out_en = 2;//set 1 to speak
            }
            else
            {
                snprintf((char*)out_txt, 256, "Unrecognized code. Please try another letter.");
                snprintf((char*)out_txt_led, 24, "  Unrecognized code");
                *out_en = 2;//set 1 to speak
            }
            //reset everything
            Reset();
        }
    }
}

void Braille_test_blk2172786367::PostRun(const volatile GLOBAL_POSTRUN_PARAM_STRUCT *arg, _BYTE *in_pins, _BYTE *out_txt, _BYTE *out_txt_led, _INT32 *out_en){
	//this method is called once after simulation is stopped and just before calling the class's destructor.
	//add your post-run code here...
}

void Braille_test_blk2172786367::Reset()
{
    m_check_state_timeout = 0;
    m_check_enabled = 0;
    for(int i=0; i<8; ++i)
    {
        m_user_code[i] = 0;
        m_prev_pins_state[i] = 0;
    }
    m_test_letter = 0;
}

void Braille_test_blk2172786367::InitScript()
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
