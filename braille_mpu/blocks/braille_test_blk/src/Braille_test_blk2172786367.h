#ifndef BRAILLE_TEST_BLK2172786367_H
#define BRAILLE_TEST_BLK2172786367_H

#include "sim_common_definitions.h"

//BLOCK_PREPROC_DEFS_HERE

class SHARED_LIB_TYPE Braille_test_blk2172786367
{
public:
	Braille_test_blk2172786367();
	~Braille_test_blk2172786367();
	void Initialize(const volatile BLOCK_CONSTRUCTOR_PARAM_STRUCT *arg);
    void PreRun(const volatile GLOBAL_PRERUN_PARAM_STRUCT *arg, _BYTE *in_pins, _BYTE *out_txt, _BYTE *out_txt_led, _INT32 *out_en);
    void Run(const volatile GLOBAL_RUN_PARAM_STRUCT *arg, _BYTE *in_pins, _BYTE *out_txt, _BYTE *out_txt_led, _INT32 *out_en);
    void PostRun(const volatile GLOBAL_POSTRUN_PARAM_STRUCT *arg, _BYTE *in_pins, _BYTE *out_txt, _BYTE *out_txt_led, _INT32 *out_en);
public:
	//port variable declaration
	//block internal parameter variable declaration
    _UINT64 in_timeout;
	//block internal initial condition variable declaration
private:
	//add your member functions declaration code here
    void InitScript();
    void Reset();
private:
	_BYTE m_prerun_count;
	//add your member variables declaration code here
    int m_script[26][6];
    _BYTE m_check_enabled;
    _UINT64 m_check_state_timeout;
    _BYTE m_prev_pins_state[8];
    _BYTE m_user_code[8];
    char m_test_letter;
};

#endif
