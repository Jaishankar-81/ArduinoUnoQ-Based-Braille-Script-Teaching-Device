#ifndef BRAILLE_WRITE_BLK2470293611_H
#define BRAILLE_WRITE_BLK2470293611_H

#include "sim_common_definitions.h"
#include <vector>
#include <string>

//BLOCK_PREPROC_DEFS_HERE

class SHARED_LIB_TYPE Braille_write_blk2470293611
{
public:
	Braille_write_blk2470293611();
	~Braille_write_blk2470293611();
	void Initialize(const volatile BLOCK_CONSTRUCTOR_PARAM_STRUCT *arg);
    void PreRun(const volatile GLOBAL_PRERUN_PARAM_STRUCT *arg, _INT32 *in_txt_aud, _BYTE *in_audio, _BYTE *in_txt, _BYTE *in_pins, _BYTE *out_dots, _INT32 *out_rec);
    void Run(const volatile GLOBAL_RUN_PARAM_STRUCT *arg, _INT32 *in_txt_aud, _BYTE *in_audio, _BYTE *in_txt, _BYTE *in_pins, _BYTE *out_dots, _INT32 *out_rec);
    void PostRun(const volatile GLOBAL_POSTRUN_PARAM_STRUCT *arg, _INT32 *in_txt_aud, _BYTE *in_audio, _BYTE *in_txt, _BYTE *in_pins, _BYTE *out_dots, _INT32 *out_rec);
public:
	//port variable declaration
	//block internal parameter variable declaration
	//block internal initial condition variable declaration
private:
	//add your member functions declaration code here
    void InitScript();
    bool IsTextChanged(_BYTE *in_txt, _BYTE *in_audio_txt, _INT32 in_sel);
    void ProcessTextEnglish(bool from_voice, char *in_txt, int in_txt_len, char *out_txt);
private:
    int m_script[26][6];
	_BYTE m_prerun_count;
	//add your member variables declaration code here
    char m_prev_txt[256];
    std::string m_user_alphabet;
    _UINT64 m_rec_en_timeout;
};

#endif
