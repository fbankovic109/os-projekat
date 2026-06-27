
kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
    80000000:	0000c117          	auipc	sp,0xc
    80000004:	b5813103          	ld	sp,-1192(sp) # 8000bb58 <_GLOBAL_OFFSET_TABLE_+0x38>
    80000008:	00001537          	lui	a0,0x1
    8000000c:	f14025f3          	csrr	a1,mhartid
    80000010:	00158593          	addi	a1,a1,1
    80000014:	02b50533          	mul	a0,a0,a1
    80000018:	00a10133          	add	sp,sp,a0
    8000001c:	0b9060ef          	jal	ra,800068d4 <start>

0000000080000020 <spin>:
    80000020:	0000006f          	j	80000020 <spin>
	...

0000000080001000 <trapEntry>:
.global trapEntry
.extern handleTrap

trapEntry:

addi sp, sp, -256
    80001000:	f0010113          	addi	sp,sp,-256

sd ra,   0(sp)
    80001004:	00113023          	sd	ra,0(sp)

sd t0,   8(sp)
    80001008:	00513423          	sd	t0,8(sp)
sd t1,  16(sp)
    8000100c:	00613823          	sd	t1,16(sp)
sd t2,  24(sp)
    80001010:	00713c23          	sd	t2,24(sp)

sd a0,  32(sp)
    80001014:	02a13023          	sd	a0,32(sp)
sd a1,  40(sp)
    80001018:	02b13423          	sd	a1,40(sp)
sd a2,  48(sp)
    8000101c:	02c13823          	sd	a2,48(sp)
sd a3,  56(sp)
    80001020:	02d13c23          	sd	a3,56(sp)
sd a4,  64(sp)
    80001024:	04e13023          	sd	a4,64(sp)
sd a5,  72(sp)
    80001028:	04f13423          	sd	a5,72(sp)
sd a6,  80(sp)
    8000102c:	05013823          	sd	a6,80(sp)
sd a7,  88(sp)
    80001030:	05113c23          	sd	a7,88(sp)

sd t3,  96(sp)
    80001034:	07c13023          	sd	t3,96(sp)
sd t4, 104(sp)
    80001038:	07d13423          	sd	t4,104(sp)
sd t5, 112(sp)
    8000103c:	07e13823          	sd	t5,112(sp)
sd t6, 120(sp)
    80001040:	07f13c23          	sd	t6,120(sp)

sd gp, 128(sp)
    80001044:	08313023          	sd	gp,128(sp)
sd tp, 136(sp)
    80001048:	08413423          	sd	tp,136(sp)

sd s0, 144(sp)
    8000104c:	08813823          	sd	s0,144(sp)
sd s1, 152(sp)
    80001050:	08913c23          	sd	s1,152(sp)
sd s2, 160(sp)
    80001054:	0b213023          	sd	s2,160(sp)
sd s3, 168(sp)
    80001058:	0b313423          	sd	s3,168(sp)
sd s4, 176(sp)
    8000105c:	0b413823          	sd	s4,176(sp)
sd s5, 184(sp)
    80001060:	0b513c23          	sd	s5,184(sp)
sd s6, 192(sp)
    80001064:	0d613023          	sd	s6,192(sp)
sd s7, 200(sp)
    80001068:	0d713423          	sd	s7,200(sp)
sd s8, 208(sp)
    8000106c:	0d813823          	sd	s8,208(sp)
sd s9, 216(sp)
    80001070:	0d913c23          	sd	s9,216(sp)
sd s10, 224(sp)
    80001074:	0fa13023          	sd	s10,224(sp)
sd s11, 232(sp)
    80001078:	0fb13423          	sd	s11,232(sp)

mv a0, sp
    8000107c:	00010513          	mv	a0,sp

call handleTrap
    80001080:	118000ef          	jal	ra,80001198 <handleTrap>

ld ra,   0(sp)
    80001084:	00013083          	ld	ra,0(sp)

ld t0,   8(sp)
    80001088:	00813283          	ld	t0,8(sp)
ld t1,  16(sp)
    8000108c:	01013303          	ld	t1,16(sp)
ld t2,  24(sp)
    80001090:	01813383          	ld	t2,24(sp)

ld a0,  32(sp)
    80001094:	02013503          	ld	a0,32(sp)
ld a1,  40(sp)
    80001098:	02813583          	ld	a1,40(sp)
ld a2,  48(sp)
    8000109c:	03013603          	ld	a2,48(sp)
ld a3,  56(sp)
    800010a0:	03813683          	ld	a3,56(sp)
ld a4,  64(sp)
    800010a4:	04013703          	ld	a4,64(sp)
ld a5,  72(sp)
    800010a8:	04813783          	ld	a5,72(sp)
ld a6,  80(sp)
    800010ac:	05013803          	ld	a6,80(sp)
ld a7,  88(sp)
    800010b0:	05813883          	ld	a7,88(sp)

ld t3,  96(sp)
    800010b4:	06013e03          	ld	t3,96(sp)
ld t4, 104(sp)
    800010b8:	06813e83          	ld	t4,104(sp)
ld t5, 112(sp)
    800010bc:	07013f03          	ld	t5,112(sp)
ld t6, 120(sp)
    800010c0:	07813f83          	ld	t6,120(sp)

ld gp, 128(sp)
    800010c4:	08013183          	ld	gp,128(sp)
ld tp, 136(sp)
    800010c8:	08813203          	ld	tp,136(sp)

ld s0, 144(sp)
    800010cc:	09013403          	ld	s0,144(sp)
ld s1, 152(sp)
    800010d0:	09813483          	ld	s1,152(sp)
ld s2, 160(sp)
    800010d4:	0a013903          	ld	s2,160(sp)
ld s3, 168(sp)
    800010d8:	0a813983          	ld	s3,168(sp)
ld s4, 176(sp)
    800010dc:	0b013a03          	ld	s4,176(sp)
ld s5, 184(sp)
    800010e0:	0b813a83          	ld	s5,184(sp)
ld s6, 192(sp)
    800010e4:	0c013b03          	ld	s6,192(sp)
ld s7, 200(sp)
    800010e8:	0c813b83          	ld	s7,200(sp)
ld s8, 208(sp)
    800010ec:	0d013c03          	ld	s8,208(sp)
ld s9, 216(sp)
    800010f0:	0d813c83          	ld	s9,216(sp)
ld s10, 224(sp)
    800010f4:	0e013d03          	ld	s10,224(sp)
ld s11, 232(sp)
    800010f8:	0e813d83          	ld	s11,232(sp)

addi sp, sp, 256
    800010fc:	10010113          	addi	sp,sp,256

    80001100:	10200073          	sret

0000000080001104 <contextSwitch>:
.global contextSwitch

contextSwitch:

sd ra,   0(a0)
    80001104:	00153023          	sd	ra,0(a0) # 1000 <_entry-0x7ffff000>
sd sp,   8(a0)
    80001108:	00253423          	sd	sp,8(a0)

sd s0,  16(a0)
    8000110c:	00853823          	sd	s0,16(a0)
sd s1,  24(a0)
    80001110:	00953c23          	sd	s1,24(a0)
sd s2,  32(a0)
    80001114:	03253023          	sd	s2,32(a0)
sd s3,  40(a0)
    80001118:	03353423          	sd	s3,40(a0)
sd s4,  48(a0)
    8000111c:	03453823          	sd	s4,48(a0)
sd s5,  56(a0)
    80001120:	03553c23          	sd	s5,56(a0)
sd s6,  64(a0)
    80001124:	05653023          	sd	s6,64(a0)
sd s7,  72(a0)
    80001128:	05753423          	sd	s7,72(a0)
sd s8,  80(a0)
    8000112c:	05853823          	sd	s8,80(a0)
sd s9,  88(a0)
    80001130:	05953c23          	sd	s9,88(a0)
sd s10, 96(a0)
    80001134:	07a53023          	sd	s10,96(a0)
sd s11, 104(a0)
    80001138:	07b53423          	sd	s11,104(a0)

ld ra,   0(a1)
    8000113c:	0005b083          	ld	ra,0(a1)
ld sp,   8(a1)
    80001140:	0085b103          	ld	sp,8(a1)

ld s0,  16(a1)
    80001144:	0105b403          	ld	s0,16(a1)
ld s1,  24(a1)
    80001148:	0185b483          	ld	s1,24(a1)
ld s2,  32(a1)
    8000114c:	0205b903          	ld	s2,32(a1)
ld s3,  40(a1)
    80001150:	0285b983          	ld	s3,40(a1)
ld s4,  48(a1)
    80001154:	0305ba03          	ld	s4,48(a1)
ld s5,  56(a1)
    80001158:	0385ba83          	ld	s5,56(a1)
ld s6,  64(a1)
    8000115c:	0405bb03          	ld	s6,64(a1)
ld s7,  72(a1)
    80001160:	0485bb83          	ld	s7,72(a1)
ld s8,  80(a1)
    80001164:	0505bc03          	ld	s8,80(a1)
ld s9,  88(a1)
    80001168:	0585bc83          	ld	s9,88(a1)
ld s10, 96(a1)
    8000116c:	0605bd03          	ld	s10,96(a1)
ld s11, 104(a1)
    80001170:	0685bd83          	ld	s11,104(a1)

    80001174:	00008067          	ret

0000000080001178 <copy_and_swap>:
# a1 holds expected value
# a2 holds desired value
# a0 holds return value, 0 if successful, !0 otherwise
.global copy_and_swap
copy_and_swap:
    lr.w t0, (a0)          # Load original value.
    80001178:	100522af          	lr.w	t0,(a0)
    bne t0, a1, fail       # Doesn’t match, so fail.
    8000117c:	00b29a63          	bne	t0,a1,80001190 <fail>
    sc.w t0, a2, (a0)      # Try to update.
    80001180:	18c522af          	sc.w	t0,a2,(a0)
    bnez t0, copy_and_swap # Retry if store-conditional failed.
    80001184:	fe029ae3          	bnez	t0,80001178 <copy_and_swap>
    li a0, 0               # Set return to success.
    80001188:	00000513          	li	a0,0
    jr ra                  # Return.
    8000118c:	00008067          	ret

0000000080001190 <fail>:
    fail:
    li a0, 1               # Set return to failure.
    80001190:	00100513          	li	a0,1
    80001194:	00008067          	ret

0000000080001198 <handleTrap>:


extern void printStr(const char* s);

extern "C" void handleTrap(TrapFrame* frame)
{
    80001198:	fb010113          	addi	sp,sp,-80
    8000119c:	04113423          	sd	ra,72(sp)
    800011a0:	04813023          	sd	s0,64(sp)
    800011a4:	02913c23          	sd	s1,56(sp)
    800011a8:	03213823          	sd	s2,48(sp)
    800011ac:	03313423          	sd	s3,40(sp)
    800011b0:	03413023          	sd	s4,32(sp)
    800011b4:	01513c23          	sd	s5,24(sp)
    800011b8:	01613823          	sd	s6,16(sp)
    800011bc:	01713423          	sd	s7,8(sp)
    800011c0:	01813023          	sd	s8,0(sp)
    800011c4:	05010413          	addi	s0,sp,80
    unsigned long scauseValue;

    asm volatile("csrr %0, scause" : "=r"(scauseValue));
    800011c8:	14202773          	csrr	a4,scause

    if (scauseValue == 8 || scauseValue == 9)
    800011cc:	ff870693          	addi	a3,a4,-8
    800011d0:	00100793          	li	a5,1
    800011d4:	04d7f663          	bgeu	a5,a3,80001220 <handleTrap+0x88>
            }
        }
        asm volatile("csrw sstatus, %0" : : "r"(sstatus));
        asm volatile("csrw sepc, %0" : :"r"(sepc));
    }
    else if (scauseValue == 0x8000000000000001UL)
    800011d8:	fff00793          	li	a5,-1
    800011dc:	03f79793          	slli	a5,a5,0x3f
    800011e0:	00178793          	addi	a5,a5,1
    800011e4:	32f70a63          	beq	a4,a5,80001518 <handleTrap+0x380>

        // constexpr unsigned long SIP_SSIP = 1UL << 1;
        //
        // asm volatile("csrc sip, %0" : : "r"(SIP_SSIP));
    }
    else if (scauseValue == 0x8000000000000009UL)
    800011e8:	fff00793          	li	a5,-1
    800011ec:	03f79793          	slli	a5,a5,0x3f
    800011f0:	00978793          	addi	a5,a5,9
    800011f4:	08f71263          	bne	a4,a5,80001278 <handleTrap+0xe0>
    {
        int irq = plic_claim();
    800011f8:	00006097          	auipc	ra,0x6
    800011fc:	f3c080e7          	jalr	-196(ra) # 80007134 <plic_claim>
    80001200:	00050493          	mv	s1,a0
        if (irq == 10) KConsole::getInstance().handleInterrupt();
    80001204:	00a00793          	li	a5,10
    80001208:	36f50e63          	beq	a0,a5,80001584 <handleTrap+0x3ec>
        if (irq != 0) plic_complete(irq);
    8000120c:	06048663          	beqz	s1,80001278 <handleTrap+0xe0>
    80001210:	00048513          	mv	a0,s1
    80001214:	00006097          	auipc	ra,0x6
    80001218:	f58080e7          	jalr	-168(ra) # 8000716c <plic_complete>
    }

}
    8000121c:	05c0006f          	j	80001278 <handleTrap+0xe0>
    80001220:	00050493          	mv	s1,a0
        asm volatile("csrr %0, sstatus" : "=r"(sstatus));
    80001224:	100029f3          	csrr	s3,sstatus
        asm volatile("csrr %0, sepc" : "=r"(sepc));
    80001228:	14102973          	csrr	s2,sepc
        sepc += 4;
    8000122c:	00490913          	addi	s2,s2,4
        switch (frame->a0)
    80001230:	02053783          	ld	a5,32(a0)
    80001234:	04200713          	li	a4,66
    80001238:	2cf76a63          	bltu	a4,a5,8000150c <handleTrap+0x374>
    8000123c:	00279793          	slli	a5,a5,0x2
    80001240:	00008717          	auipc	a4,0x8
    80001244:	de070713          	addi	a4,a4,-544 # 80009020 <CONSOLE_STATUS+0x10>
    80001248:	00e787b3          	add	a5,a5,a4
    8000124c:	0007a783          	lw	a5,0(a5)
    80001250:	00e787b3          	add	a5,a5,a4
    80001254:	00078067          	jr	a5
                    MemoryAllocator::getInstance().mem_alloc(frame->a1);
    80001258:	00002097          	auipc	ra,0x2
    8000125c:	9fc080e7          	jalr	-1540(ra) # 80002c54 <_ZN15MemoryAllocator11getInstanceEv>
    80001260:	0284b583          	ld	a1,40(s1)
    80001264:	00002097          	auipc	ra,0x2
    80001268:	a4c080e7          	jalr	-1460(ra) # 80002cb0 <_ZN15MemoryAllocator9mem_allocEm>
                frame->a0 = (unsigned long)result;
    8000126c:	02a4b023          	sd	a0,32(s1)
        asm volatile("csrw sstatus, %0" : : "r"(sstatus));
    80001270:	10099073          	csrw	sstatus,s3
        asm volatile("csrw sepc, %0" : :"r"(sepc));
    80001274:	14191073          	csrw	sepc,s2
}
    80001278:	04813083          	ld	ra,72(sp)
    8000127c:	04013403          	ld	s0,64(sp)
    80001280:	03813483          	ld	s1,56(sp)
    80001284:	03013903          	ld	s2,48(sp)
    80001288:	02813983          	ld	s3,40(sp)
    8000128c:	02013a03          	ld	s4,32(sp)
    80001290:	01813a83          	ld	s5,24(sp)
    80001294:	01013b03          	ld	s6,16(sp)
    80001298:	00813b83          	ld	s7,8(sp)
    8000129c:	00013c03          	ld	s8,0(sp)
    800012a0:	05010113          	addi	sp,sp,80
    800012a4:	00008067          	ret
                    MemoryAllocator::getInstance().mem_free(
    800012a8:	00002097          	auipc	ra,0x2
    800012ac:	9ac080e7          	jalr	-1620(ra) # 80002c54 <_ZN15MemoryAllocator11getInstanceEv>
    800012b0:	0284b583          	ld	a1,40(s1)
    800012b4:	00002097          	auipc	ra,0x2
    800012b8:	aa8080e7          	jalr	-1368(ra) # 80002d5c <_ZN15MemoryAllocator8mem_freeEPv>
                frame->a0 = (unsigned long)result;
    800012bc:	02a4b023          	sd	a0,32(s1)
                break;
    800012c0:	fb1ff06f          	j	80001270 <handleTrap+0xd8>
                thread_t* handle = (thread_t*)frame->a1;
    800012c4:	02853a03          	ld	s4,40(a0)
                TCB::Body body = (TCB::Body)frame->a2;
    800012c8:	03053a83          	ld	s5,48(a0)
                void* arg = (void*)frame->a3;
    800012cc:	03853b83          	ld	s7,56(a0)
                    (unsigned long*)frame->a4;
    800012d0:	04053b03          	ld	s6,64(a0)
                if (handle == nullptr ||
    800012d4:	000a0663          	beqz	s4,800012e0 <handleTrap+0x148>
    800012d8:	000a8463          	beqz	s5,800012e0 <handleTrap+0x148>
                    body == nullptr ||
    800012dc:	000b1863          	bnez	s6,800012ec <handleTrap+0x154>
                    frame->a0 = (unsigned long)-1;
    800012e0:	fff00793          	li	a5,-1
    800012e4:	02f4b023          	sd	a5,32(s1)
    800012e8:	f89ff06f          	j	80001270 <handleTrap+0xd8>
                    TCB* thread = new TCB(body, arg, stack, false);
    800012ec:	09800513          	li	a0,152
    800012f0:	00001097          	auipc	ra,0x1
    800012f4:	688080e7          	jalr	1672(ra) # 80002978 <_ZN3TCBnwEm>
    800012f8:	00050c13          	mv	s8,a0
    800012fc:	00000713          	li	a4,0
    80001300:	000b0693          	mv	a3,s6
    80001304:	000b8613          	mv	a2,s7
    80001308:	000a8593          	mv	a1,s5
    8000130c:	00001097          	auipc	ra,0x1
    80001310:	4c4080e7          	jalr	1220(ra) # 800027d0 <_ZN3TCBC1EPFvPvES0_Pmb>
                    if (thread == nullptr)
    80001314:	020c0263          	beqz	s8,80001338 <handleTrap+0x1a0>
                        Scheduler::getInstance().put(thread);
    80001318:	00001097          	auipc	ra,0x1
    8000131c:	9dc080e7          	jalr	-1572(ra) # 80001cf4 <_ZN9Scheduler11getInstanceEv>
    80001320:	000c0593          	mv	a1,s8
    80001324:	00001097          	auipc	ra,0x1
    80001328:	a2c080e7          	jalr	-1492(ra) # 80001d50 <_ZN9Scheduler3putEP3TCB>
                        *handle = (thread_t)thread;
    8000132c:	018a3023          	sd	s8,0(s4)
                        frame->a0 = 0;
    80001330:	0204b023          	sd	zero,32(s1)
    80001334:	f3dff06f          	j	80001270 <handleTrap+0xd8>
                        frame->a0 = (unsigned long)-1;
    80001338:	fff00793          	li	a5,-1
    8000133c:	02f4b023          	sd	a5,32(s1)
    80001340:	f31ff06f          	j	80001270 <handleTrap+0xd8>
        return &context;
    }

    static TCB* getRunning()
    {
        return running;
    80001344:	0000b797          	auipc	a5,0xb
    80001348:	81c7b783          	ld	a5,-2020(a5) # 8000bb60 <_GLOBAL_OFFSET_TABLE_+0x40>
    8000134c:	0007b783          	ld	a5,0(a5)
                if (running == nullptr)
    80001350:	00078e63          	beqz	a5,8000136c <handleTrap+0x1d4>
                    frame->a0 = 0;
    80001354:	02053023          	sd	zero,32(a0)
        running = newRunning;
    }

    void setFinished(bool fin)
    {
        finished = fin;
    80001358:	00100713          	li	a4,1
    8000135c:	06e788a3          	sb	a4,113(a5)
                    TCB::dispatch();
    80001360:	00001097          	auipc	ra,0x1
    80001364:	574080e7          	jalr	1396(ra) # 800028d4 <_ZN3TCB8dispatchEv>
    80001368:	f09ff06f          	j	80001270 <handleTrap+0xd8>
                    frame->a0 = (unsigned long)-1;
    8000136c:	fff00793          	li	a5,-1
    80001370:	02f53023          	sd	a5,32(a0)
    80001374:	efdff06f          	j	80001270 <handleTrap+0xd8>
                frame->a0 = 0;
    80001378:	02053023          	sd	zero,32(a0)
                TCB::dispatch();
    8000137c:	00001097          	auipc	ra,0x1
    80001380:	558080e7          	jalr	1368(ra) # 800028d4 <_ZN3TCB8dispatchEv>
                break;
    80001384:	eedff06f          	j	80001270 <handleTrap+0xd8>
                sem_t* handle = (sem_t*)frame->a1;
    80001388:	02853a03          	ld	s4,40(a0)
                unsigned init = (unsigned)frame->a2;
    8000138c:	03052b03          	lw	s6,48(a0)
                if (handle == nullptr)
    80001390:	000a1863          	bnez	s4,800013a0 <handleTrap+0x208>
                    frame->a0 = (unsigned long)-1;
    80001394:	fff00793          	li	a5,-1
    80001398:	02f53023          	sd	a5,32(a0)
    8000139c:	ed5ff06f          	j	80001270 <handleTrap+0xd8>
                    KSemaphore* semaphore = new KSemaphore(init);
    800013a0:	01800513          	li	a0,24
    800013a4:	00002097          	auipc	ra,0x2
    800013a8:	a9c080e7          	jalr	-1380(ra) # 80002e40 <_ZN10KSemaphorenwEm>
    800013ac:	00050a93          	mv	s5,a0
    800013b0:	000b0593          	mv	a1,s6
    800013b4:	00002097          	auipc	ra,0x2
    800013b8:	a64080e7          	jalr	-1436(ra) # 80002e18 <_ZN10KSemaphoreC1Ej>
                    if (semaphore == nullptr)
    800013bc:	000a8863          	beqz	s5,800013cc <handleTrap+0x234>
                        *handle = (sem_t)semaphore;
    800013c0:	015a3023          	sd	s5,0(s4)
                        frame->a0 = 0;
    800013c4:	0204b023          	sd	zero,32(s1)
    800013c8:	ea9ff06f          	j	80001270 <handleTrap+0xd8>
                        frame->a0 = (unsigned long)-1;
    800013cc:	fff00793          	li	a5,-1
    800013d0:	02f4b023          	sd	a5,32(s1)
    800013d4:	e9dff06f          	j	80001270 <handleTrap+0xd8>
                sem_t handle = (sem_t)frame->a1;
    800013d8:	02853503          	ld	a0,40(a0)
                if (handle == nullptr)
    800013dc:	00051863          	bnez	a0,800013ec <handleTrap+0x254>
                    frame->a0 = (unsigned long)-1;
    800013e0:	fff00793          	li	a5,-1
    800013e4:	02f4b023          	sd	a5,32(s1)
    800013e8:	e89ff06f          	j	80001270 <handleTrap+0xd8>
                    int result = semaphore->close();
    800013ec:	00002097          	auipc	ra,0x2
    800013f0:	c1c080e7          	jalr	-996(ra) # 80003008 <_ZN10KSemaphore5closeEv>
                    frame->a0 = (unsigned long)result;
    800013f4:	02a4b023          	sd	a0,32(s1)
    800013f8:	e79ff06f          	j	80001270 <handleTrap+0xd8>
                sem_t handle = (sem_t)frame->a1;
    800013fc:	02853503          	ld	a0,40(a0)
                if (handle == nullptr)
    80001400:	00051863          	bnez	a0,80001410 <handleTrap+0x278>
                    frame->a0 = (unsigned long)-1;
    80001404:	fff00793          	li	a5,-1
    80001408:	02f4b023          	sd	a5,32(s1)
    8000140c:	e65ff06f          	j	80001270 <handleTrap+0xd8>
                    int result = semaphore->wait();
    80001410:	00002097          	auipc	ra,0x2
    80001414:	d10080e7          	jalr	-752(ra) # 80003120 <_ZN10KSemaphore4waitEv>
                    frame->a0 = (unsigned long)result;
    80001418:	02a4b023          	sd	a0,32(s1)
    8000141c:	e55ff06f          	j	80001270 <handleTrap+0xd8>
                sem_t handle = (sem_t)frame->a1;
    80001420:	02853503          	ld	a0,40(a0)
                if (handle == nullptr)
    80001424:	00051863          	bnez	a0,80001434 <handleTrap+0x29c>
                    frame->a0 = (unsigned long)-1;
    80001428:	fff00793          	li	a5,-1
    8000142c:	02f4b023          	sd	a5,32(s1)
    80001430:	e41ff06f          	j	80001270 <handleTrap+0xd8>
                    int result = semaphore->signal();
    80001434:	00002097          	auipc	ra,0x2
    80001438:	dac080e7          	jalr	-596(ra) # 800031e0 <_ZN10KSemaphore6signalEv>
                    frame->a0 = (unsigned long)result;
    8000143c:	02a4b023          	sd	a0,32(s1)
    80001440:	e31ff06f          	j	80001270 <handleTrap+0xd8>
                sem_t handle = (sem_t)frame->a1;
    80001444:	02853503          	ld	a0,40(a0)
                unsigned n = (unsigned)frame->a2;
    80001448:	0304a583          	lw	a1,48(s1)
                if (handle == nullptr) frame->a0 = (unsigned long)-1;
    8000144c:	00051863          	bnez	a0,8000145c <handleTrap+0x2c4>
    80001450:	fff00793          	li	a5,-1
    80001454:	02f4b023          	sd	a5,32(s1)
    80001458:	e19ff06f          	j	80001270 <handleTrap+0xd8>
                    frame->a0 = (unsigned long)semaphore->wait_n(n);
    8000145c:	00002097          	auipc	ra,0x2
    80001460:	c20080e7          	jalr	-992(ra) # 8000307c <_ZN10KSemaphore6wait_nEj>
    80001464:	02a4b023          	sd	a0,32(s1)
    80001468:	e09ff06f          	j	80001270 <handleTrap+0xd8>
                sem_t handle = (sem_t)frame->a1;
    8000146c:	02853503          	ld	a0,40(a0)
                unsigned n = (unsigned)frame->a2;
    80001470:	0304a583          	lw	a1,48(s1)
                if (handle == nullptr) frame->a0 = (unsigned long)-1;
    80001474:	00051863          	bnez	a0,80001484 <handleTrap+0x2ec>
    80001478:	fff00793          	li	a5,-1
    8000147c:	02f4b023          	sd	a5,32(s1)
    80001480:	df1ff06f          	j	80001270 <handleTrap+0xd8>
                    frame->a0 = (unsigned long)semaphore->signal_n(n);
    80001484:	00002097          	auipc	ra,0x2
    80001488:	cc8080e7          	jalr	-824(ra) # 8000314c <_ZN10KSemaphore8signal_nEj>
    8000148c:	02a4b023          	sd	a0,32(s1)
    80001490:	de1ff06f          	j	80001270 <handleTrap+0xd8>
                time_t time = (time_t)frame->a1;
    80001494:	02853a03          	ld	s4,40(a0)
                int result = SleepQueue::getInstance().put(TCB::getRunning(),
    80001498:	00001097          	auipc	ra,0x1
    8000149c:	078080e7          	jalr	120(ra) # 80002510 <_ZN10SleepQueue11getInstanceEv>
    800014a0:	000a0613          	mv	a2,s4
    800014a4:	0000a797          	auipc	a5,0xa
    800014a8:	6bc7b783          	ld	a5,1724(a5) # 8000bb60 <_GLOBAL_OFFSET_TABLE_+0x40>
    800014ac:	0007b583          	ld	a1,0(a5)
    800014b0:	00001097          	auipc	ra,0x1
    800014b4:	118080e7          	jalr	280(ra) # 800025c8 <_ZN10SleepQueue3putEP3TCBm>
    800014b8:	00050a13          	mv	s4,a0
                if (result == 0) TCB::dispatch();
    800014bc:	00050663          	beqz	a0,800014c8 <handleTrap+0x330>
                frame->a0 = (unsigned long)result;
    800014c0:	0344b023          	sd	s4,32(s1)
                break;
    800014c4:	dadff06f          	j	80001270 <handleTrap+0xd8>
                if (result == 0) TCB::dispatch();
    800014c8:	00001097          	auipc	ra,0x1
    800014cc:	40c080e7          	jalr	1036(ra) # 800028d4 <_ZN3TCB8dispatchEv>
    800014d0:	ff1ff06f          	j	800014c0 <handleTrap+0x328>
                char c = KConsole::getInstance().get();
    800014d4:	00000097          	auipc	ra,0x0
    800014d8:	4f8080e7          	jalr	1272(ra) # 800019cc <_ZN8KConsole11getInstanceEv>
    800014dc:	00000097          	auipc	ra,0x0
    800014e0:	710080e7          	jalr	1808(ra) # 80001bec <_ZN8KConsole3getEv>
                frame->a0 = (unsigned long)c;
    800014e4:	02a4b023          	sd	a0,32(s1)
                break;
    800014e8:	d89ff06f          	j	80001270 <handleTrap+0xd8>
                char c = (char)frame->a1;
    800014ec:	02854a03          	lbu	s4,40(a0)
                KConsole::getInstance().put(c);
    800014f0:	00000097          	auipc	ra,0x0
    800014f4:	4dc080e7          	jalr	1244(ra) # 800019cc <_ZN8KConsole11getInstanceEv>
    800014f8:	000a0593          	mv	a1,s4
    800014fc:	00000097          	auipc	ra,0x0
    80001500:	690080e7          	jalr	1680(ra) # 80001b8c <_ZN8KConsole3putEc>
                frame->a0 = 0;
    80001504:	0204b023          	sd	zero,32(s1)
                break;
    80001508:	d69ff06f          	j	80001270 <handleTrap+0xd8>
                frame->a0 = (unsigned long)-1;
    8000150c:	fff00793          	li	a5,-1
    80001510:	02f4b023          	sd	a5,32(s1)
                break;
    80001514:	d5dff06f          	j	80001270 <handleTrap+0xd8>
        asm volatile("csrc sip, %0" : : "r"(SIP_SSIP));
    80001518:	00200793          	li	a5,2
    8000151c:	1447b073          	csrc	sip,a5
        SleepQueue::getInstance().tick();
    80001520:	00001097          	auipc	ra,0x1
    80001524:	ff0080e7          	jalr	-16(ra) # 80002510 <_ZN10SleepQueue11getInstanceEv>
    80001528:	00001097          	auipc	ra,0x1
    8000152c:	180080e7          	jalr	384(ra) # 800026a8 <_ZN10SleepQueue4tickEv>
        TCB::timeSliceCounter++;
    80001530:	0000a717          	auipc	a4,0xa
    80001534:	61073703          	ld	a4,1552(a4) # 8000bb40 <_GLOBAL_OFFSET_TABLE_+0x20>
    80001538:	00073783          	ld	a5,0(a4)
    8000153c:	00178793          	addi	a5,a5,1
    80001540:	00f73023          	sd	a5,0(a4)
        return running;
    80001544:	0000a717          	auipc	a4,0xa
    80001548:	61c73703          	ld	a4,1564(a4) # 8000bb60 <_GLOBAL_OFFSET_TABLE_+0x40>
    8000154c:	00073703          	ld	a4,0(a4)
        if (TCB::getRunning() &&
    80001550:	d20704e3          	beqz	a4,80001278 <handleTrap+0xe0>
        return waitError;
    }

    unsigned long getTimeSlice() const
    {
        return timeSlice;
    80001554:	09073703          	ld	a4,144(a4)
    80001558:	d2e7e0e3          	bltu	a5,a4,80001278 <handleTrap+0xe0>
            asm volatile("csrr %0, sstatus" : "=r"(sstatus));
    8000155c:	10002973          	csrr	s2,sstatus
            asm volatile("csrr %0, sepc" : "=r"(sepc));
    80001560:	141024f3          	csrr	s1,sepc
            TCB::timeSliceCounter = 0;
    80001564:	0000a797          	auipc	a5,0xa
    80001568:	5dc7b783          	ld	a5,1500(a5) # 8000bb40 <_GLOBAL_OFFSET_TABLE_+0x20>
    8000156c:	0007b023          	sd	zero,0(a5)
            TCB::dispatch();
    80001570:	00001097          	auipc	ra,0x1
    80001574:	364080e7          	jalr	868(ra) # 800028d4 <_ZN3TCB8dispatchEv>
            asm volatile("csrw sstatus, %0" : : "r"(sstatus));
    80001578:	10091073          	csrw	sstatus,s2
            asm volatile("csrw sepc, %0" : :"r"(sepc));
    8000157c:	14149073          	csrw	sepc,s1
    80001580:	cf9ff06f          	j	80001278 <handleTrap+0xe0>
        if (irq == 10) KConsole::getInstance().handleInterrupt();
    80001584:	00000097          	auipc	ra,0x0
    80001588:	448080e7          	jalr	1096(ra) # 800019cc <_ZN8KConsole11getInstanceEv>
    8000158c:	00000097          	auipc	ra,0x0
    80001590:	6ac080e7          	jalr	1708(ra) # 80001c38 <_ZN8KConsole15handleInterruptEv>
    80001594:	c79ff06f          	j	8000120c <handleTrap+0x74>
    80001598:	00050493          	mv	s1,a0
                    TCB* thread = new TCB(body, arg, stack, false);
    8000159c:	000c0513          	mv	a0,s8
    800015a0:	00001097          	auipc	ra,0x1
    800015a4:	4d8080e7          	jalr	1240(ra) # 80002a78 <_ZN3TCBdlEPv>
    800015a8:	00048513          	mv	a0,s1
    800015ac:	0000c097          	auipc	ra,0xc
    800015b0:	9dc080e7          	jalr	-1572(ra) # 8000cf88 <_Unwind_Resume>
    800015b4:	00050493          	mv	s1,a0
                    KSemaphore* semaphore = new KSemaphore(init);
    800015b8:	000a8513          	mv	a0,s5
    800015bc:	00002097          	auipc	ra,0x2
    800015c0:	8c8080e7          	jalr	-1848(ra) # 80002e84 <_ZN10KSemaphoredlEPv>
    800015c4:	00048513          	mv	a0,s1
    800015c8:	0000c097          	auipc	ra,0xc
    800015cc:	9c0080e7          	jalr	-1600(ra) # 8000cf88 <_Unwind_Resume>

00000000800015d0 <_Z14initializeTrapv>:

void initializeTrap()
{
    800015d0:	ff010113          	addi	sp,sp,-16
    800015d4:	00813423          	sd	s0,8(sp)
    800015d8:	01010413          	addi	s0,sp,16
    unsigned long trapAddress = (unsigned long) trapEntry;
    800015dc:	0000a797          	auipc	a5,0xa
    800015e0:	56c7b783          	ld	a5,1388(a5) # 8000bb48 <_GLOBAL_OFFSET_TABLE_+0x28>

    asm volatile ("csrw stvec, %0" : : "r" (trapAddress));
    800015e4:	10579073          	csrw	stvec,a5

    constexpr unsigned long SIE_SSIE = 1UL << 1;
    constexpr unsigned long SIE_SEIE = 1UL << 9;
    constexpr unsigned long SSTATUS_SIE = 1UL << 1;

    asm volatile("csrs sie, %0" : : "r"(SIE_SSIE | SIE_SEIE));
    800015e8:	20200793          	li	a5,514
    800015ec:	1047a073          	csrs	sie,a5
    asm volatile("csrs sstatus, %0" : : "r"(SSTATUS_SIE));
    800015f0:	00200793          	li	a5,2
    800015f4:	1007a073          	csrs	sstatus,a5
}
    800015f8:	00813403          	ld	s0,8(sp)
    800015fc:	01010113          	addi	sp,sp,16
    80001600:	00008067          	ret

0000000080001604 <_Z9mem_allocm>:
#include "../h/syscall_c.hpp"

#include "../h/MemoryAllocator.hpp"

void* mem_alloc (size_t size)
{
    80001604:	ff010113          	addi	sp,sp,-16
    80001608:	00813423          	sd	s0,8(sp)
    8000160c:	01010413          	addi	s0,sp,16
    if (size == 0) return nullptr;
    80001610:	02050063          	beqz	a0,80001630 <_Z9mem_allocm+0x2c>
    size_t blocks = (size + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;
    80001614:	03f50593          	addi	a1,a0,63

    register unsigned long a0 asm("a0") = 0x01;
    80001618:	00100513          	li	a0,1
    register unsigned long a1 asm("a1") = blocks;
    8000161c:	0065d593          	srli	a1,a1,0x6

    asm volatile ("ecall" : "+r"(a0) : "r"(a1) : "memory");
    80001620:	00000073          	ecall

    return (void*)a0;
}
    80001624:	00813403          	ld	s0,8(sp)
    80001628:	01010113          	addi	sp,sp,16
    8000162c:	00008067          	ret
    if (size == 0) return nullptr;
    80001630:	00000513          	li	a0,0
    80001634:	ff1ff06f          	j	80001624 <_Z9mem_allocm+0x20>

0000000080001638 <_Z8mem_freePv>:

int mem_free(void* ptr)
{
    80001638:	ff010113          	addi	sp,sp,-16
    8000163c:	00813423          	sd	s0,8(sp)
    80001640:	01010413          	addi	s0,sp,16
    if (ptr == nullptr) return -1;
    80001644:	02050063          	beqz	a0,80001664 <_Z8mem_freePv+0x2c>
    80001648:	00050593          	mv	a1,a0
    register unsigned long a0 asm("a0") = 0x02;
    8000164c:	00200513          	li	a0,2
    register unsigned long a1 asm("a1") = (unsigned long) ptr;

    asm volatile ("ecall" : "+r"(a0) : "r"(a1) : "memory");
    80001650:	00000073          	ecall

    return (int)a0;
    80001654:	0005051b          	sext.w	a0,a0
}
    80001658:	00813403          	ld	s0,8(sp)
    8000165c:	01010113          	addi	sp,sp,16
    80001660:	00008067          	ret
    if (ptr == nullptr) return -1;
    80001664:	fff00513          	li	a0,-1
    80001668:	ff1ff06f          	j	80001658 <_Z8mem_freePv+0x20>

000000008000166c <_Z13thread_createPP7_threadPFvPvES2_>:

int thread_create(thread_t* handle, void (*start_routine)(void*), void* arg)
{
    8000166c:	fd010113          	addi	sp,sp,-48
    80001670:	02113423          	sd	ra,40(sp)
    80001674:	02813023          	sd	s0,32(sp)
    80001678:	00913c23          	sd	s1,24(sp)
    8000167c:	01213823          	sd	s2,16(sp)
    80001680:	01313423          	sd	s3,8(sp)
    80001684:	03010413          	addi	s0,sp,48
    if (handle == nullptr || start_routine == nullptr) return -1;
    80001688:	08050263          	beqz	a0,8000170c <_Z13thread_createPP7_threadPFvPvES2_+0xa0>
    8000168c:	00050493          	mv	s1,a0
    80001690:	00058913          	mv	s2,a1
    80001694:	00060993          	mv	s3,a2
    80001698:	06058e63          	beqz	a1,80001714 <_Z13thread_createPP7_threadPFvPvES2_+0xa8>

    *handle = nullptr;
    8000169c:	00053023          	sd	zero,0(a0)

    void* stackMem = mem_alloc(DEFAULT_STACK_SIZE);
    800016a0:	00001537          	lui	a0,0x1
    800016a4:	00000097          	auipc	ra,0x0
    800016a8:	f60080e7          	jalr	-160(ra) # 80001604 <_Z9mem_allocm>
    800016ac:	00050793          	mv	a5,a0

    if (!stackMem) return -1;
    800016b0:	06050663          	beqz	a0,8000171c <_Z13thread_createPP7_threadPFvPvES2_+0xb0>

    unsigned long stackTop = (unsigned long) stackMem + DEFAULT_STACK_SIZE;

    register unsigned long a0 asm("a0") = 0x11;
    800016b4:	01100513          	li	a0,17
    register unsigned long a1 asm("a1") = (unsigned long)handle;
    800016b8:	00048593          	mv	a1,s1
    register unsigned long a2 asm("a2") = (unsigned long)start_routine;
    800016bc:	00090613          	mv	a2,s2
    register unsigned long a3 asm("a3") = (unsigned long)arg;
    800016c0:	00098693          	mv	a3,s3
    register unsigned long a4 asm("a4") = stackTop;
    800016c4:	00001737          	lui	a4,0x1
    800016c8:	00e78733          	add	a4,a5,a4

    asm volatile("ecall" : "+r"(a0) : "r"(a1), "r"(a2), "r"(a3), "r"(a4): "memory");
    800016cc:	00000073          	ecall

    int result = (int)a0;
    800016d0:	0005049b          	sext.w	s1,a0

    if (result < 0) mem_free(stackMem);
    800016d4:	02051713          	slli	a4,a0,0x20
    800016d8:	02074263          	bltz	a4,800016fc <_Z13thread_createPP7_threadPFvPvES2_+0x90>
    return result;
}
    800016dc:	00048513          	mv	a0,s1
    800016e0:	02813083          	ld	ra,40(sp)
    800016e4:	02013403          	ld	s0,32(sp)
    800016e8:	01813483          	ld	s1,24(sp)
    800016ec:	01013903          	ld	s2,16(sp)
    800016f0:	00813983          	ld	s3,8(sp)
    800016f4:	03010113          	addi	sp,sp,48
    800016f8:	00008067          	ret
    if (result < 0) mem_free(stackMem);
    800016fc:	00078513          	mv	a0,a5
    80001700:	00000097          	auipc	ra,0x0
    80001704:	f38080e7          	jalr	-200(ra) # 80001638 <_Z8mem_freePv>
    80001708:	fd5ff06f          	j	800016dc <_Z13thread_createPP7_threadPFvPvES2_+0x70>
    if (handle == nullptr || start_routine == nullptr) return -1;
    8000170c:	fff00493          	li	s1,-1
    80001710:	fcdff06f          	j	800016dc <_Z13thread_createPP7_threadPFvPvES2_+0x70>
    80001714:	fff00493          	li	s1,-1
    80001718:	fc5ff06f          	j	800016dc <_Z13thread_createPP7_threadPFvPvES2_+0x70>
    if (!stackMem) return -1;
    8000171c:	fff00493          	li	s1,-1
    80001720:	fbdff06f          	j	800016dc <_Z13thread_createPP7_threadPFvPvES2_+0x70>

0000000080001724 <_Z15thread_dispatchv>:

void thread_dispatch ()
{
    80001724:	ff010113          	addi	sp,sp,-16
    80001728:	00813423          	sd	s0,8(sp)
    8000172c:	01010413          	addi	s0,sp,16
    register unsigned long a0 asm("a0") = 0x13;
    80001730:	01300513          	li	a0,19
    asm volatile ("ecall" : "+r"(a0) : : "memory");
    80001734:	00000073          	ecall
}
    80001738:	00813403          	ld	s0,8(sp)
    8000173c:	01010113          	addi	sp,sp,16
    80001740:	00008067          	ret

0000000080001744 <_Z11thread_exitv>:

int thread_exit()
{
    80001744:	ff010113          	addi	sp,sp,-16
    80001748:	00813423          	sd	s0,8(sp)
    8000174c:	01010413          	addi	s0,sp,16
    register unsigned long a0 asm("a0") = 0x12;
    80001750:	01200513          	li	a0,18
    asm volatile ("ecall" : "+r"(a0) : : "memory");
    80001754:	00000073          	ecall

    return (int)a0;
}
    80001758:	0005051b          	sext.w	a0,a0
    8000175c:	00813403          	ld	s0,8(sp)
    80001760:	01010113          	addi	sp,sp,16
    80001764:	00008067          	ret

0000000080001768 <_Z8sem_openPP4_semj>:

int sem_open(sem_t* handle, unsigned init)
{
    80001768:	ff010113          	addi	sp,sp,-16
    8000176c:	00813423          	sd	s0,8(sp)
    80001770:	01010413          	addi	s0,sp,16
    if (handle == nullptr) return -1;
    80001774:	02050a63          	beqz	a0,800017a8 <_Z8sem_openPP4_semj+0x40>
    80001778:	00050793          	mv	a5,a0
    8000177c:	00058613          	mv	a2,a1

    *handle = nullptr;
    80001780:	00053023          	sd	zero,0(a0) # 1000 <_entry-0x7ffff000>
    register unsigned long a0 asm("a0") = 0x21;
    80001784:	02100513          	li	a0,33
    register unsigned long a1 asm("a1") = (unsigned long)handle;
    80001788:	00078593          	mv	a1,a5
    register unsigned long a2 asm("a2") = (unsigned long)init;
    8000178c:	02061613          	slli	a2,a2,0x20
    80001790:	02065613          	srli	a2,a2,0x20

    asm volatile ("ecall" : "+r"(a0) : "r"(a1), "r"(a2): "memory");
    80001794:	00000073          	ecall
    return (int)a0;
    80001798:	0005051b          	sext.w	a0,a0
}
    8000179c:	00813403          	ld	s0,8(sp)
    800017a0:	01010113          	addi	sp,sp,16
    800017a4:	00008067          	ret
    if (handle == nullptr) return -1;
    800017a8:	fff00513          	li	a0,-1
    800017ac:	ff1ff06f          	j	8000179c <_Z8sem_openPP4_semj+0x34>

00000000800017b0 <_Z9sem_closeP4_sem>:

int sem_close(sem_t handle)
{
    800017b0:	ff010113          	addi	sp,sp,-16
    800017b4:	00813423          	sd	s0,8(sp)
    800017b8:	01010413          	addi	s0,sp,16
    if (handle == nullptr) return -1;
    800017bc:	02050063          	beqz	a0,800017dc <_Z9sem_closeP4_sem+0x2c>
    800017c0:	00050593          	mv	a1,a0

    register unsigned long a0 asm("a0") = 0x22;
    800017c4:	02200513          	li	a0,34
    register unsigned long a1 asm("a1") = (unsigned long)handle;

    asm volatile ("ecall" : "+r"(a0) : "r"(a1) : "memory");
    800017c8:	00000073          	ecall
    return (int)a0;
    800017cc:	0005051b          	sext.w	a0,a0
}
    800017d0:	00813403          	ld	s0,8(sp)
    800017d4:	01010113          	addi	sp,sp,16
    800017d8:	00008067          	ret
    if (handle == nullptr) return -1;
    800017dc:	fff00513          	li	a0,-1
    800017e0:	ff1ff06f          	j	800017d0 <_Z9sem_closeP4_sem+0x20>

00000000800017e4 <_Z8sem_waitP4_sem>:

int sem_wait(sem_t id)
{
    800017e4:	ff010113          	addi	sp,sp,-16
    800017e8:	00813423          	sd	s0,8(sp)
    800017ec:	01010413          	addi	s0,sp,16
    if (id == nullptr) return -1;
    800017f0:	02050063          	beqz	a0,80001810 <_Z8sem_waitP4_sem+0x2c>
    800017f4:	00050593          	mv	a1,a0

    register unsigned long a0 asm("a0") = 0x23;
    800017f8:	02300513          	li	a0,35
    register unsigned long a1 asm("a1") = (unsigned long)id;

    asm volatile ("ecall" : "+r"(a0) : "r"(a1): "memory");
    800017fc:	00000073          	ecall
    return (int)a0;
    80001800:	0005051b          	sext.w	a0,a0
}
    80001804:	00813403          	ld	s0,8(sp)
    80001808:	01010113          	addi	sp,sp,16
    8000180c:	00008067          	ret
    if (id == nullptr) return -1;
    80001810:	fff00513          	li	a0,-1
    80001814:	ff1ff06f          	j	80001804 <_Z8sem_waitP4_sem+0x20>

0000000080001818 <_Z10sem_signalP4_sem>:

int sem_signal(sem_t id)
{
    80001818:	ff010113          	addi	sp,sp,-16
    8000181c:	00813423          	sd	s0,8(sp)
    80001820:	01010413          	addi	s0,sp,16
    if (id == nullptr) return -1;
    80001824:	02050063          	beqz	a0,80001844 <_Z10sem_signalP4_sem+0x2c>
    80001828:	00050593          	mv	a1,a0

    register unsigned long a0 asm("a0") = 0x24;
    8000182c:	02400513          	li	a0,36
    register unsigned long a1 asm("a1") = (unsigned long)id;

    asm volatile ("ecall" : "+r"(a0) : "r"(a1): "memory");
    80001830:	00000073          	ecall
    return (int)a0;
    80001834:	0005051b          	sext.w	a0,a0
}
    80001838:	00813403          	ld	s0,8(sp)
    8000183c:	01010113          	addi	sp,sp,16
    80001840:	00008067          	ret
    if (id == nullptr) return -1;
    80001844:	fff00513          	li	a0,-1
    80001848:	ff1ff06f          	j	80001838 <_Z10sem_signalP4_sem+0x20>

000000008000184c <_Z10sem_wait_nP4_semj>:

int sem_wait_n(sem_t id, unsigned n)
{
    8000184c:	ff010113          	addi	sp,sp,-16
    80001850:	00813423          	sd	s0,8(sp)
    80001854:	01010413          	addi	s0,sp,16
    if (id == nullptr || n == 0) return -1;
    80001858:	02050a63          	beqz	a0,8000188c <_Z10sem_wait_nP4_semj+0x40>
    8000185c:	00050793          	mv	a5,a0
    80001860:	00058613          	mv	a2,a1
    80001864:	02058863          	beqz	a1,80001894 <_Z10sem_wait_nP4_semj+0x48>

    register unsigned long a0 asm("a0") = 0x25;
    80001868:	02500513          	li	a0,37
    register unsigned long a1 asm("a1") = (unsigned long)id;
    8000186c:	00078593          	mv	a1,a5
    register unsigned long a2 asm("a2") = (unsigned long)n;
    80001870:	02061613          	slli	a2,a2,0x20
    80001874:	02065613          	srli	a2,a2,0x20

    asm volatile ("ecall" : "+r"(a0) : "r"(a1), "r"(a2) : "memory");
    80001878:	00000073          	ecall

    return (int)a0;
    8000187c:	0005051b          	sext.w	a0,a0
}
    80001880:	00813403          	ld	s0,8(sp)
    80001884:	01010113          	addi	sp,sp,16
    80001888:	00008067          	ret
    if (id == nullptr || n == 0) return -1;
    8000188c:	fff00513          	li	a0,-1
    80001890:	ff1ff06f          	j	80001880 <_Z10sem_wait_nP4_semj+0x34>
    80001894:	fff00513          	li	a0,-1
    80001898:	fe9ff06f          	j	80001880 <_Z10sem_wait_nP4_semj+0x34>

000000008000189c <_Z12sem_signal_nP4_semj>:

int sem_signal_n(sem_t id, unsigned n)
{
    8000189c:	ff010113          	addi	sp,sp,-16
    800018a0:	00813423          	sd	s0,8(sp)
    800018a4:	01010413          	addi	s0,sp,16
    if (id == nullptr || n == 0) return -1;
    800018a8:	02050a63          	beqz	a0,800018dc <_Z12sem_signal_nP4_semj+0x40>
    800018ac:	00050793          	mv	a5,a0
    800018b0:	00058613          	mv	a2,a1
    800018b4:	02058863          	beqz	a1,800018e4 <_Z12sem_signal_nP4_semj+0x48>

    register unsigned long a0 asm("a0") = 0x26;
    800018b8:	02600513          	li	a0,38
    register unsigned long a1 asm("a1") = (unsigned long)id;
    800018bc:	00078593          	mv	a1,a5
    register unsigned long a2 asm("a2") = (unsigned long)n;
    800018c0:	02061613          	slli	a2,a2,0x20
    800018c4:	02065613          	srli	a2,a2,0x20

    asm volatile ("ecall" : "+r"(a0) : "r"(a1), "r"(a2) : "memory");
    800018c8:	00000073          	ecall

    return (int)a0;
    800018cc:	0005051b          	sext.w	a0,a0
}
    800018d0:	00813403          	ld	s0,8(sp)
    800018d4:	01010113          	addi	sp,sp,16
    800018d8:	00008067          	ret
    if (id == nullptr || n == 0) return -1;
    800018dc:	fff00513          	li	a0,-1
    800018e0:	ff1ff06f          	j	800018d0 <_Z12sem_signal_nP4_semj+0x34>
    800018e4:	fff00513          	li	a0,-1
    800018e8:	fe9ff06f          	j	800018d0 <_Z12sem_signal_nP4_semj+0x34>

00000000800018ec <_Z10time_sleepm>:

int time_sleep(time_t time)
{
    800018ec:	ff010113          	addi	sp,sp,-16
    800018f0:	00813423          	sd	s0,8(sp)
    800018f4:	01010413          	addi	s0,sp,16
    800018f8:	00050593          	mv	a1,a0
    register unsigned long a0 asm("a0") = 0x31;
    800018fc:	03100513          	li	a0,49
    register unsigned long a1 asm("a1") = time;

    asm volatile ("ecall" : "+r"(a0) : "r"(a1): "memory");
    80001900:	00000073          	ecall

    return (int)a0;
}
    80001904:	0005051b          	sext.w	a0,a0
    80001908:	00813403          	ld	s0,8(sp)
    8000190c:	01010113          	addi	sp,sp,16
    80001910:	00008067          	ret

0000000080001914 <_Z4putcc>:

void putc(char c)
{
    80001914:	ff010113          	addi	sp,sp,-16
    80001918:	00813423          	sd	s0,8(sp)
    8000191c:	01010413          	addi	s0,sp,16
    80001920:	00050593          	mv	a1,a0
    register unsigned long a0 asm("a0") = 0x42;
    80001924:	04200513          	li	a0,66
    register unsigned long a1 asm("a1") = (unsigned long)c;

    asm volatile ("ecall" : "+r"(a0) : "r"(a1): "memory");
    80001928:	00000073          	ecall
}
    8000192c:	00813403          	ld	s0,8(sp)
    80001930:	01010113          	addi	sp,sp,16
    80001934:	00008067          	ret

0000000080001938 <_Z4getcv>:

char getc()
{
    80001938:	ff010113          	addi	sp,sp,-16
    8000193c:	00813423          	sd	s0,8(sp)
    80001940:	01010413          	addi	s0,sp,16
    register unsigned long a0 asm("a0") = 0x41;
    80001944:	04100513          	li	a0,65

    asm volatile ("ecall" : "+r"(a0) : : "memory");
    80001948:	00000073          	ecall

    return (char)a0;
}
    8000194c:	0ff57513          	andi	a0,a0,255
    80001950:	00813403          	ld	s0,8(sp)
    80001954:	01010113          	addi	sp,sp,16
    80001958:	00008067          	ret

000000008000195c <_ZN8KConsoleC1Ev>:
#include "../h/KConsole.hpp"

KConsole::KConsole() :
    8000195c:	fe010113          	addi	sp,sp,-32
    80001960:	00113c23          	sd	ra,24(sp)
    80001964:	00813823          	sd	s0,16(sp)
    80001968:	00913423          	sd	s1,8(sp)
    8000196c:	02010413          	addi	s0,sp,32
    80001970:	00050493          	mv	s1,a0
    outputItems(0),
    outputSpace(ConsoleBuffer::BUFFER_SIZE),
    inputItems(0)
    80001974:	00001097          	auipc	ra,0x1
    80001978:	144080e7          	jalr	324(ra) # 80002ab8 <_ZN13ConsoleBufferC1Ev>
    8000197c:	10c48513          	addi	a0,s1,268
    80001980:	00001097          	auipc	ra,0x1
    80001984:	138080e7          	jalr	312(ra) # 80002ab8 <_ZN13ConsoleBufferC1Ev>
    80001988:	00000593          	li	a1,0
    8000198c:	21848513          	addi	a0,s1,536
    80001990:	00001097          	auipc	ra,0x1
    80001994:	488080e7          	jalr	1160(ra) # 80002e18 <_ZN10KSemaphoreC1Ej>
    80001998:	10000593          	li	a1,256
    8000199c:	23048513          	addi	a0,s1,560
    800019a0:	00001097          	auipc	ra,0x1
    800019a4:	478080e7          	jalr	1144(ra) # 80002e18 <_ZN10KSemaphoreC1Ej>
    800019a8:	00000593          	li	a1,0
    800019ac:	24848513          	addi	a0,s1,584
    800019b0:	00001097          	auipc	ra,0x1
    800019b4:	468080e7          	jalr	1128(ra) # 80002e18 <_ZN10KSemaphoreC1Ej>
    {}
    800019b8:	01813083          	ld	ra,24(sp)
    800019bc:	01013403          	ld	s0,16(sp)
    800019c0:	00813483          	ld	s1,8(sp)
    800019c4:	02010113          	addi	sp,sp,32
    800019c8:	00008067          	ret

00000000800019cc <_ZN8KConsole11getInstanceEv>:

KConsole& KConsole::getInstance()
{
    static KConsole instance;
    800019cc:	0000a797          	auipc	a5,0xa
    800019d0:	1e47c783          	lbu	a5,484(a5) # 8000bbb0 <_ZGVZN8KConsole11getInstanceEvE8instance>
    800019d4:	00078863          	beqz	a5,800019e4 <_ZN8KConsole11getInstanceEv+0x18>
    return instance;
}
    800019d8:	0000a517          	auipc	a0,0xa
    800019dc:	1e050513          	addi	a0,a0,480 # 8000bbb8 <_ZZN8KConsole11getInstanceEvE8instance>
    800019e0:	00008067          	ret
{
    800019e4:	ff010113          	addi	sp,sp,-16
    800019e8:	00113423          	sd	ra,8(sp)
    800019ec:	00813023          	sd	s0,0(sp)
    800019f0:	01010413          	addi	s0,sp,16
    static KConsole instance;
    800019f4:	0000a517          	auipc	a0,0xa
    800019f8:	1c450513          	addi	a0,a0,452 # 8000bbb8 <_ZZN8KConsole11getInstanceEvE8instance>
    800019fc:	00000097          	auipc	ra,0x0
    80001a00:	f60080e7          	jalr	-160(ra) # 8000195c <_ZN8KConsoleC1Ev>
    80001a04:	00100793          	li	a5,1
    80001a08:	0000a717          	auipc	a4,0xa
    80001a0c:	1af70423          	sb	a5,424(a4) # 8000bbb0 <_ZGVZN8KConsole11getInstanceEvE8instance>
}
    80001a10:	0000a517          	auipc	a0,0xa
    80001a14:	1a850513          	addi	a0,a0,424 # 8000bbb8 <_ZZN8KConsole11getInstanceEvE8instance>
    80001a18:	00813083          	ld	ra,8(sp)
    80001a1c:	00013403          	ld	s0,0(sp)
    80001a20:	01010113          	addi	sp,sp,16
    80001a24:	00008067          	ret

0000000080001a28 <_ZN8KConsole14outputConsumerEPv>:
    outputBuffer.put(c);
    outputItems.signal();
}

void KConsole::outputConsumer(void*)
{
    80001a28:	fd010113          	addi	sp,sp,-48
    80001a2c:	02113423          	sd	ra,40(sp)
    80001a30:	02813023          	sd	s0,32(sp)
    80001a34:	00913c23          	sd	s1,24(sp)
    80001a38:	03010413          	addi	s0,sp,48
    KConsole& console = KConsole::getInstance();
    80001a3c:	00000097          	auipc	ra,0x0
    80001a40:	f90080e7          	jalr	-112(ra) # 800019cc <_ZN8KConsole11getInstanceEv>
    80001a44:	00050493          	mv	s1,a0
    80001a48:	0180006f          	j	80001a60 <_ZN8KConsole14outputConsumerEPv+0x38>
        console.outputSpace.signal();

        while ((*(volatile unsigned char*)CONSOLE_STATUS & (1 << 5)) == 0)
        {}

        *(volatile unsigned char*)CONSOLE_TX_DATA = c;
    80001a4c:	0000a797          	auipc	a5,0xa
    80001a50:	1047b783          	ld	a5,260(a5) # 8000bb50 <_GLOBAL_OFFSET_TABLE_+0x30>
    80001a54:	0007b783          	ld	a5,0(a5)
    80001a58:	fdf44703          	lbu	a4,-33(s0)
    80001a5c:	00e78023          	sb	a4,0(a5)
        console.outputItems.wait();
    80001a60:	21848513          	addi	a0,s1,536
    80001a64:	00001097          	auipc	ra,0x1
    80001a68:	6bc080e7          	jalr	1724(ra) # 80003120 <_ZN10KSemaphore4waitEv>
        console.outputBuffer.get(c);
    80001a6c:	fdf40593          	addi	a1,s0,-33
    80001a70:	00048513          	mv	a0,s1
    80001a74:	00001097          	auipc	ra,0x1
    80001a78:	124080e7          	jalr	292(ra) # 80002b98 <_ZN13ConsoleBuffer3getERc>
        console.outputSpace.signal();
    80001a7c:	23048513          	addi	a0,s1,560
    80001a80:	00001097          	auipc	ra,0x1
    80001a84:	760080e7          	jalr	1888(ra) # 800031e0 <_ZN10KSemaphore6signalEv>
        while ((*(volatile unsigned char*)CONSOLE_STATUS & (1 << 5)) == 0)
    80001a88:	0000a797          	auipc	a5,0xa
    80001a8c:	0a87b783          	ld	a5,168(a5) # 8000bb30 <_GLOBAL_OFFSET_TABLE_+0x10>
    80001a90:	0007b783          	ld	a5,0(a5)
    80001a94:	0007c783          	lbu	a5,0(a5)
    80001a98:	0ff7f793          	andi	a5,a5,255
    80001a9c:	0207f793          	andi	a5,a5,32
    80001aa0:	fe0784e3          	beqz	a5,80001a88 <_ZN8KConsole14outputConsumerEPv+0x60>
    80001aa4:	fa9ff06f          	j	80001a4c <_ZN8KConsole14outputConsumerEPv+0x24>

0000000080001aa8 <_ZN8KConsole17initializeKThreadEv>:
{
    80001aa8:	fd010113          	addi	sp,sp,-48
    80001aac:	02113423          	sd	ra,40(sp)
    80001ab0:	02813023          	sd	s0,32(sp)
    80001ab4:	00913c23          	sd	s1,24(sp)
    80001ab8:	01213823          	sd	s2,16(sp)
    80001abc:	01313423          	sd	s3,8(sp)
    80001ac0:	03010413          	addi	s0,sp,48
    void* stackBase = MemoryAllocator::getInstance().mem_alloc(blocks);
    80001ac4:	00001097          	auipc	ra,0x1
    80001ac8:	190080e7          	jalr	400(ra) # 80002c54 <_ZN15MemoryAllocator11getInstanceEv>
    80001acc:	04000593          	li	a1,64
    80001ad0:	00001097          	auipc	ra,0x1
    80001ad4:	1e0080e7          	jalr	480(ra) # 80002cb0 <_ZN15MemoryAllocator9mem_allocEm>
    if (!stackBase) return -1;
    80001ad8:	08050863          	beqz	a0,80001b68 <_ZN8KConsole17initializeKThreadEv+0xc0>
    80001adc:	00050493          	mv	s1,a0
    unsigned long* stackTop = (unsigned long*)((char*)stackBase + DEFAULT_STACK_SIZE);
    80001ae0:	000019b7          	lui	s3,0x1
    80001ae4:	013509b3          	add	s3,a0,s3
        stackTop, true);
    80001ae8:	09800513          	li	a0,152
    80001aec:	00001097          	auipc	ra,0x1
    80001af0:	e8c080e7          	jalr	-372(ra) # 80002978 <_ZN3TCBnwEm>
    80001af4:	00050913          	mv	s2,a0
    80001af8:	00100713          	li	a4,1
    80001afc:	00098693          	mv	a3,s3
    80001b00:	00000613          	li	a2,0
    80001b04:	00000597          	auipc	a1,0x0
    80001b08:	f2458593          	addi	a1,a1,-220 # 80001a28 <_ZN8KConsole14outputConsumerEPv>
    80001b0c:	00001097          	auipc	ra,0x1
    80001b10:	cc4080e7          	jalr	-828(ra) # 800027d0 <_ZN3TCBC1EPFvPvES0_Pmb>
    if (!outputThread)
    80001b14:	02090c63          	beqz	s2,80001b4c <_ZN8KConsole17initializeKThreadEv+0xa4>
    Scheduler::getInstance().put(outputThread);
    80001b18:	00000097          	auipc	ra,0x0
    80001b1c:	1dc080e7          	jalr	476(ra) # 80001cf4 <_ZN9Scheduler11getInstanceEv>
    80001b20:	00090593          	mv	a1,s2
    80001b24:	00000097          	auipc	ra,0x0
    80001b28:	22c080e7          	jalr	556(ra) # 80001d50 <_ZN9Scheduler3putEP3TCB>
    return 0;
    80001b2c:	00000513          	li	a0,0
}
    80001b30:	02813083          	ld	ra,40(sp)
    80001b34:	02013403          	ld	s0,32(sp)
    80001b38:	01813483          	ld	s1,24(sp)
    80001b3c:	01013903          	ld	s2,16(sp)
    80001b40:	00813983          	ld	s3,8(sp)
    80001b44:	03010113          	addi	sp,sp,48
    80001b48:	00008067          	ret
        MemoryAllocator::getInstance().mem_free(stackBase);
    80001b4c:	00001097          	auipc	ra,0x1
    80001b50:	108080e7          	jalr	264(ra) # 80002c54 <_ZN15MemoryAllocator11getInstanceEv>
    80001b54:	00048593          	mv	a1,s1
    80001b58:	00001097          	auipc	ra,0x1
    80001b5c:	204080e7          	jalr	516(ra) # 80002d5c <_ZN15MemoryAllocator8mem_freeEPv>
        return -1;
    80001b60:	fff00513          	li	a0,-1
    80001b64:	fcdff06f          	j	80001b30 <_ZN8KConsole17initializeKThreadEv+0x88>
    if (!stackBase) return -1;
    80001b68:	fff00513          	li	a0,-1
    80001b6c:	fc5ff06f          	j	80001b30 <_ZN8KConsole17initializeKThreadEv+0x88>
    80001b70:	00050493          	mv	s1,a0
        stackTop, true);
    80001b74:	00090513          	mv	a0,s2
    80001b78:	00001097          	auipc	ra,0x1
    80001b7c:	f00080e7          	jalr	-256(ra) # 80002a78 <_ZN3TCBdlEPv>
    80001b80:	00048513          	mv	a0,s1
    80001b84:	0000b097          	auipc	ra,0xb
    80001b88:	404080e7          	jalr	1028(ra) # 8000cf88 <_Unwind_Resume>

0000000080001b8c <_ZN8KConsole3putEc>:
{
    80001b8c:	fe010113          	addi	sp,sp,-32
    80001b90:	00113c23          	sd	ra,24(sp)
    80001b94:	00813823          	sd	s0,16(sp)
    80001b98:	00913423          	sd	s1,8(sp)
    80001b9c:	01213023          	sd	s2,0(sp)
    80001ba0:	02010413          	addi	s0,sp,32
    80001ba4:	00050493          	mv	s1,a0
    80001ba8:	00058913          	mv	s2,a1
    outputSpace.wait();
    80001bac:	23050513          	addi	a0,a0,560
    80001bb0:	00001097          	auipc	ra,0x1
    80001bb4:	570080e7          	jalr	1392(ra) # 80003120 <_ZN10KSemaphore4waitEv>
    outputBuffer.put(c);
    80001bb8:	00090593          	mv	a1,s2
    80001bbc:	00048513          	mv	a0,s1
    80001bc0:	00001097          	auipc	ra,0x1
    80001bc4:	f60080e7          	jalr	-160(ra) # 80002b20 <_ZN13ConsoleBuffer3putEc>
    outputItems.signal();
    80001bc8:	21848513          	addi	a0,s1,536
    80001bcc:	00001097          	auipc	ra,0x1
    80001bd0:	614080e7          	jalr	1556(ra) # 800031e0 <_ZN10KSemaphore6signalEv>
}
    80001bd4:	01813083          	ld	ra,24(sp)
    80001bd8:	01013403          	ld	s0,16(sp)
    80001bdc:	00813483          	ld	s1,8(sp)
    80001be0:	00013903          	ld	s2,0(sp)
    80001be4:	02010113          	addi	sp,sp,32
    80001be8:	00008067          	ret

0000000080001bec <_ZN8KConsole3getEv>:
    }
}

char KConsole::get()
{
    80001bec:	fd010113          	addi	sp,sp,-48
    80001bf0:	02113423          	sd	ra,40(sp)
    80001bf4:	02813023          	sd	s0,32(sp)
    80001bf8:	00913c23          	sd	s1,24(sp)
    80001bfc:	03010413          	addi	s0,sp,48
    80001c00:	00050493          	mv	s1,a0
    inputItems.wait();
    80001c04:	24850513          	addi	a0,a0,584
    80001c08:	00001097          	auipc	ra,0x1
    80001c0c:	518080e7          	jalr	1304(ra) # 80003120 <_ZN10KSemaphore4waitEv>
    char c;
    inputBuffer.get(c);
    80001c10:	fdf40593          	addi	a1,s0,-33
    80001c14:	10c48513          	addi	a0,s1,268
    80001c18:	00001097          	auipc	ra,0x1
    80001c1c:	f80080e7          	jalr	-128(ra) # 80002b98 <_ZN13ConsoleBuffer3getERc>
    return c;
}
    80001c20:	fdf44503          	lbu	a0,-33(s0)
    80001c24:	02813083          	ld	ra,40(sp)
    80001c28:	02013403          	ld	s0,32(sp)
    80001c2c:	01813483          	ld	s1,24(sp)
    80001c30:	03010113          	addi	sp,sp,48
    80001c34:	00008067          	ret

0000000080001c38 <_ZN8KConsole15handleInterruptEv>:

void KConsole::handleInterrupt()
{
    80001c38:	fd010113          	addi	sp,sp,-48
    80001c3c:	02113423          	sd	ra,40(sp)
    80001c40:	02813023          	sd	s0,32(sp)
    80001c44:	00913c23          	sd	s1,24(sp)
    80001c48:	01213823          	sd	s2,16(sp)
    80001c4c:	01313423          	sd	s3,8(sp)
    80001c50:	03010413          	addi	s0,sp,48
    80001c54:	00050993          	mv	s3,a0
    while ((*(volatile unsigned char*)CONSOLE_STATUS & 1) != 0)
    80001c58:	0000a797          	auipc	a5,0xa
    80001c5c:	ed87b783          	ld	a5,-296(a5) # 8000bb30 <_GLOBAL_OFFSET_TABLE_+0x10>
    80001c60:	0007b783          	ld	a5,0(a5)
    80001c64:	0007c783          	lbu	a5,0(a5)
    80001c68:	0017f793          	andi	a5,a5,1
    80001c6c:	04078663          	beqz	a5,80001cb8 <_ZN8KConsole15handleInterruptEv+0x80>
    {
        char c = *(volatile unsigned char*)CONSOLE_RX_DATA;
    80001c70:	0000a797          	auipc	a5,0xa
    80001c74:	eb87b783          	ld	a5,-328(a5) # 8000bb28 <_GLOBAL_OFFSET_TABLE_+0x8>
    80001c78:	0007b783          	ld	a5,0(a5)
    80001c7c:	0007c583          	lbu	a1,0(a5)
    80001c80:	0ff5f493          	andi	s1,a1,255

        if (!inputBuffer.isFull())
    80001c84:	10c98913          	addi	s2,s3,268 # 110c <_entry-0x7fffeef4>
    80001c88:	00090513          	mv	a0,s2
    80001c8c:	00001097          	auipc	ra,0x1
    80001c90:	e70080e7          	jalr	-400(ra) # 80002afc <_ZNK13ConsoleBuffer6isFullEv>
    80001c94:	fc0512e3          	bnez	a0,80001c58 <_ZN8KConsole15handleInterruptEv+0x20>
        {
            inputBuffer.put(c);
    80001c98:	00048593          	mv	a1,s1
    80001c9c:	00090513          	mv	a0,s2
    80001ca0:	00001097          	auipc	ra,0x1
    80001ca4:	e80080e7          	jalr	-384(ra) # 80002b20 <_ZN13ConsoleBuffer3putEc>
            inputItems.signal();
    80001ca8:	24898513          	addi	a0,s3,584
    80001cac:	00001097          	auipc	ra,0x1
    80001cb0:	534080e7          	jalr	1332(ra) # 800031e0 <_ZN10KSemaphore6signalEv>
    80001cb4:	fa5ff06f          	j	80001c58 <_ZN8KConsole15handleInterruptEv+0x20>
        }
    }
    80001cb8:	02813083          	ld	ra,40(sp)
    80001cbc:	02013403          	ld	s0,32(sp)
    80001cc0:	01813483          	ld	s1,24(sp)
    80001cc4:	01013903          	ld	s2,16(sp)
    80001cc8:	00813983          	ld	s3,8(sp)
    80001ccc:	03010113          	addi	sp,sp,48
    80001cd0:	00008067          	ret

0000000080001cd4 <_ZN9SchedulerC1Ev>:
#include "../h/Scheduler.hpp"

Scheduler::Scheduler()
    80001cd4:	ff010113          	addi	sp,sp,-16
    80001cd8:	00813423          	sd	s0,8(sp)
    80001cdc:	01010413          	addi	s0,sp,16
    : head(nullptr), tail(nullptr) {}
    80001ce0:	00053023          	sd	zero,0(a0)
    80001ce4:	00053423          	sd	zero,8(a0)
    80001ce8:	00813403          	ld	s0,8(sp)
    80001cec:	01010113          	addi	sp,sp,16
    80001cf0:	00008067          	ret

0000000080001cf4 <_ZN9Scheduler11getInstanceEv>:

Scheduler& Scheduler::getInstance()
{
    static Scheduler instance;
    80001cf4:	0000a797          	auipc	a5,0xa
    80001cf8:	1247c783          	lbu	a5,292(a5) # 8000be18 <_ZGVZN9Scheduler11getInstanceEvE8instance>
    80001cfc:	00078863          	beqz	a5,80001d0c <_ZN9Scheduler11getInstanceEv+0x18>
    return instance;
}
    80001d00:	0000a517          	auipc	a0,0xa
    80001d04:	12050513          	addi	a0,a0,288 # 8000be20 <_ZZN9Scheduler11getInstanceEvE8instance>
    80001d08:	00008067          	ret
{
    80001d0c:	ff010113          	addi	sp,sp,-16
    80001d10:	00113423          	sd	ra,8(sp)
    80001d14:	00813023          	sd	s0,0(sp)
    80001d18:	01010413          	addi	s0,sp,16
    static Scheduler instance;
    80001d1c:	0000a517          	auipc	a0,0xa
    80001d20:	10450513          	addi	a0,a0,260 # 8000be20 <_ZZN9Scheduler11getInstanceEvE8instance>
    80001d24:	00000097          	auipc	ra,0x0
    80001d28:	fb0080e7          	jalr	-80(ra) # 80001cd4 <_ZN9SchedulerC1Ev>
    80001d2c:	00100793          	li	a5,1
    80001d30:	0000a717          	auipc	a4,0xa
    80001d34:	0ef70423          	sb	a5,232(a4) # 8000be18 <_ZGVZN9Scheduler11getInstanceEvE8instance>
}
    80001d38:	0000a517          	auipc	a0,0xa
    80001d3c:	0e850513          	addi	a0,a0,232 # 8000be20 <_ZZN9Scheduler11getInstanceEvE8instance>
    80001d40:	00813083          	ld	ra,8(sp)
    80001d44:	00013403          	ld	s0,0(sp)
    80001d48:	01010113          	addi	sp,sp,16
    80001d4c:	00008067          	ret

0000000080001d50 <_ZN9Scheduler3putEP3TCB>:

void Scheduler::put(TCB* thread)
{
    80001d50:	fe010113          	addi	sp,sp,-32
    80001d54:	00113c23          	sd	ra,24(sp)
    80001d58:	00813823          	sd	s0,16(sp)
    80001d5c:	00913423          	sd	s1,8(sp)
    80001d60:	01213023          	sd	s2,0(sp)
    80001d64:	02010413          	addi	s0,sp,32
    80001d68:	00050493          	mv	s1,a0
    80001d6c:	00058913          	mv	s2,a1
    size_t size = (sizeof(Node) + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;
    Node* node = (Node*)MemoryAllocator::getInstance().mem_alloc(size);
    80001d70:	00001097          	auipc	ra,0x1
    80001d74:	ee4080e7          	jalr	-284(ra) # 80002c54 <_ZN15MemoryAllocator11getInstanceEv>
    80001d78:	00100593          	li	a1,1
    80001d7c:	00001097          	auipc	ra,0x1
    80001d80:	f34080e7          	jalr	-204(ra) # 80002cb0 <_ZN15MemoryAllocator9mem_allocEm>

    if (!node) return;
    80001d84:	02050063          	beqz	a0,80001da4 <_ZN9Scheduler3putEP3TCB+0x54>
    node->thread = thread;
    80001d88:	01253023          	sd	s2,0(a0)
    node->next = nullptr;
    80001d8c:	00053423          	sd	zero,8(a0)

    if (!head)
    80001d90:	0004b783          	ld	a5,0(s1)
    80001d94:	02078463          	beqz	a5,80001dbc <_ZN9Scheduler3putEP3TCB+0x6c>
    {
        head = tail = node;
    }else
    {
        tail->next = node;
    80001d98:	0084b783          	ld	a5,8(s1)
    80001d9c:	00a7b423          	sd	a0,8(a5)
        tail = node;
    80001da0:	00a4b423          	sd	a0,8(s1)
    }
}
    80001da4:	01813083          	ld	ra,24(sp)
    80001da8:	01013403          	ld	s0,16(sp)
    80001dac:	00813483          	ld	s1,8(sp)
    80001db0:	00013903          	ld	s2,0(sp)
    80001db4:	02010113          	addi	sp,sp,32
    80001db8:	00008067          	ret
        head = tail = node;
    80001dbc:	00a4b423          	sd	a0,8(s1)
    80001dc0:	00a4b023          	sd	a0,0(s1)
    80001dc4:	fe1ff06f          	j	80001da4 <_ZN9Scheduler3putEP3TCB+0x54>

0000000080001dc8 <_ZN9Scheduler3getEv>:

TCB* Scheduler::get()
{
    80001dc8:	fe010113          	addi	sp,sp,-32
    80001dcc:	00113c23          	sd	ra,24(sp)
    80001dd0:	00813823          	sd	s0,16(sp)
    80001dd4:	00913423          	sd	s1,8(sp)
    80001dd8:	01213023          	sd	s2,0(sp)
    80001ddc:	02010413          	addi	s0,sp,32
    if (!head) return nullptr;
    80001de0:	00053483          	ld	s1,0(a0)
    80001de4:	04048863          	beqz	s1,80001e34 <_ZN9Scheduler3getEv+0x6c>

    Node* currentNode = head;
    TCB* currentThread = currentNode->thread;
    80001de8:	0004b903          	ld	s2,0(s1)

    if (head->next) head = head->next;
    80001dec:	0084b783          	ld	a5,8(s1)
    80001df0:	02078c63          	beqz	a5,80001e28 <_ZN9Scheduler3getEv+0x60>
    80001df4:	00f53023          	sd	a5,0(a0)
        head = nullptr;
        tail = nullptr;
    }


    MemoryAllocator::getInstance().mem_free((void*)currentNode);
    80001df8:	00001097          	auipc	ra,0x1
    80001dfc:	e5c080e7          	jalr	-420(ra) # 80002c54 <_ZN15MemoryAllocator11getInstanceEv>
    80001e00:	00048593          	mv	a1,s1
    80001e04:	00001097          	auipc	ra,0x1
    80001e08:	f58080e7          	jalr	-168(ra) # 80002d5c <_ZN15MemoryAllocator8mem_freeEPv>
    return currentThread;

    80001e0c:	00090513          	mv	a0,s2
    80001e10:	01813083          	ld	ra,24(sp)
    80001e14:	01013403          	ld	s0,16(sp)
    80001e18:	00813483          	ld	s1,8(sp)
    80001e1c:	00013903          	ld	s2,0(sp)
    80001e20:	02010113          	addi	sp,sp,32
    80001e24:	00008067          	ret
        head = nullptr;
    80001e28:	00053023          	sd	zero,0(a0)
        tail = nullptr;
    80001e2c:	00053423          	sd	zero,8(a0)
    80001e30:	fc9ff06f          	j	80001df8 <_ZN9Scheduler3getEv+0x30>
    if (!head) return nullptr;
    80001e34:	00048913          	mv	s2,s1
    80001e38:	fd5ff06f          	j	80001e0c <_ZN9Scheduler3getEv+0x44>

0000000080001e3c <main>:
        userMainFinished = true;
    }
};

int main()
{
    80001e3c:	fe010113          	addi	sp,sp,-32
    80001e40:	00113c23          	sd	ra,24(sp)
    80001e44:	00813823          	sd	s0,16(sp)
    80001e48:	00913423          	sd	s1,8(sp)
    80001e4c:	01213023          	sd	s2,0(sp)
    80001e50:	02010413          	addi	s0,sp,32
    initializeTrap();
    80001e54:	fffff097          	auipc	ra,0xfffff
    80001e58:	77c080e7          	jalr	1916(ra) # 800015d0 <_Z14initializeTrapv>

    TCB* mainThread = new TCB();
    80001e5c:	09800513          	li	a0,152
    80001e60:	00001097          	auipc	ra,0x1
    80001e64:	b18080e7          	jalr	-1256(ra) # 80002978 <_ZN3TCBnwEm>
    80001e68:	00050493          	mv	s1,a0
    80001e6c:	00001097          	auipc	ra,0x1
    80001e70:	8f0080e7          	jalr	-1808(ra) # 8000275c <_ZN3TCBC1Ev>

    if (mainThread == nullptr)
    80001e74:	0e048863          	beqz	s1,80001f64 <main+0x128>
        return running;
    }

    static void setRunning(TCB* newRunning)
    {
        running = newRunning;
    80001e78:	0000a797          	auipc	a5,0xa
    80001e7c:	ce87b783          	ld	a5,-792(a5) # 8000bb60 <_GLOBAL_OFFSET_TABLE_+0x40>
    80001e80:	0097b023          	sd	s1,0(a5)
        return -1;
    }

    TCB::setRunning(mainThread);

    if (TCB::initializeIdle() < 0)
    80001e84:	00001097          	auipc	ra,0x1
    80001e88:	b38080e7          	jalr	-1224(ra) # 800029bc <_ZN3TCB14initializeIdleEv>
    80001e8c:	0e054063          	bltz	a0,80001f6c <main+0x130>
    {
        return -1;
    }

    if (KConsole::getInstance().initializeKThread() < 0)
    80001e90:	00000097          	auipc	ra,0x0
    80001e94:	b3c080e7          	jalr	-1220(ra) # 800019cc <_ZN8KConsole11getInstanceEv>
    80001e98:	00000097          	auipc	ra,0x0
    80001e9c:	c10080e7          	jalr	-1008(ra) # 80001aa8 <_ZN8KConsole17initializeKThreadEv>
    80001ea0:	0c054a63          	bltz	a0,80001f74 <main+0x138>
    {
        return -1;
    }

    UserMainThread* userThread = new UserMainThread();
    80001ea4:	02000513          	li	a0,32
    80001ea8:	00000097          	auipc	ra,0x0
    80001eac:	260080e7          	jalr	608(ra) # 80002108 <_Znwm>
    80001eb0:	00050913          	mv	s2,a0
    80001eb4:	00053023          	sd	zero,0(a0)
    80001eb8:	00053423          	sd	zero,8(a0)
    80001ebc:	00053823          	sd	zero,16(a0)
    80001ec0:	00053c23          	sd	zero,24(a0)
class UserMainThread : public Thread
    80001ec4:	00000097          	auipc	ra,0x0
    80001ec8:	37c080e7          	jalr	892(ra) # 80002240 <_ZN6ThreadC1Ev>
    80001ecc:	0000a797          	auipc	a5,0xa
    80001ed0:	a1c78793          	addi	a5,a5,-1508 # 8000b8e8 <_ZTV14UserMainThread+0x10>
    80001ed4:	00f93023          	sd	a5,0(s2)

    if (userThread == nullptr)
    80001ed8:	0a090263          	beqz	s2,80001f7c <main+0x140>
    {
        return -1;
    }

    if (userThread->start() < 0)
    80001edc:	00090513          	mv	a0,s2
    80001ee0:	00000097          	auipc	ra,0x0
    80001ee4:	390080e7          	jalr	912(ra) # 80002270 <_ZN6Thread5startEv>
    80001ee8:	00054e63          	bltz	a0,80001f04 <main+0xc8>
    {
        delete userThread;
        return -1;
    }

    while (!userMainFinished)
    80001eec:	0000a797          	auipc	a5,0xa
    80001ef0:	f447c783          	lbu	a5,-188(a5) # 8000be30 <_ZL16userMainFinished>
    80001ef4:	02079463          	bnez	a5,80001f1c <main+0xe0>
    {
        Thread::dispatch();
    80001ef8:	00000097          	auipc	ra,0x0
    80001efc:	3c0080e7          	jalr	960(ra) # 800022b8 <_ZN6Thread8dispatchEv>
    while (!userMainFinished)
    80001f00:	fedff06f          	j	80001eec <main+0xb0>
        delete userThread;
    80001f04:	00093783          	ld	a5,0(s2)
    80001f08:	0087b783          	ld	a5,8(a5)
    80001f0c:	00090513          	mv	a0,s2
    80001f10:	000780e7          	jalr	a5
        return -1;
    80001f14:	fff00513          	li	a0,-1
    80001f18:	0340006f          	j	80001f4c <main+0x110>
    }

    for (int i = 0; i < 1000; i++)
    80001f1c:	00000493          	li	s1,0
    80001f20:	3e700793          	li	a5,999
    80001f24:	0097ca63          	blt	a5,s1,80001f38 <main+0xfc>
    {
        Thread::dispatch();
    80001f28:	00000097          	auipc	ra,0x0
    80001f2c:	390080e7          	jalr	912(ra) # 800022b8 <_ZN6Thread8dispatchEv>
    for (int i = 0; i < 1000; i++)
    80001f30:	0014849b          	addiw	s1,s1,1
    80001f34:	fedff06f          	j	80001f20 <main+0xe4>
    }

    delete userThread;
    80001f38:	00093783          	ld	a5,0(s2)
    80001f3c:	0087b783          	ld	a5,8(a5)
    80001f40:	00090513          	mv	a0,s2
    80001f44:	000780e7          	jalr	a5

    return 0;
    80001f48:	00000513          	li	a0,0
    80001f4c:	01813083          	ld	ra,24(sp)
    80001f50:	01013403          	ld	s0,16(sp)
    80001f54:	00813483          	ld	s1,8(sp)
    80001f58:	00013903          	ld	s2,0(sp)
    80001f5c:	02010113          	addi	sp,sp,32
    80001f60:	00008067          	ret
        return -1;
    80001f64:	fff00513          	li	a0,-1
    80001f68:	fe5ff06f          	j	80001f4c <main+0x110>
        return -1;
    80001f6c:	fff00513          	li	a0,-1
    80001f70:	fddff06f          	j	80001f4c <main+0x110>
        return -1;
    80001f74:	fff00513          	li	a0,-1
    80001f78:	fd5ff06f          	j	80001f4c <main+0x110>
        return -1;
    80001f7c:	fff00513          	li	a0,-1
    80001f80:	fcdff06f          	j	80001f4c <main+0x110>
    80001f84:	00050913          	mv	s2,a0
    TCB* mainThread = new TCB();
    80001f88:	00048513          	mv	a0,s1
    80001f8c:	00001097          	auipc	ra,0x1
    80001f90:	aec080e7          	jalr	-1300(ra) # 80002a78 <_ZN3TCBdlEPv>
    80001f94:	00090513          	mv	a0,s2
    80001f98:	0000b097          	auipc	ra,0xb
    80001f9c:	ff0080e7          	jalr	-16(ra) # 8000cf88 <_Unwind_Resume>
    80001fa0:	00050493          	mv	s1,a0
    UserMainThread* userThread = new UserMainThread();
    80001fa4:	00090513          	mv	a0,s2
    80001fa8:	00000097          	auipc	ra,0x0
    80001fac:	188080e7          	jalr	392(ra) # 80002130 <_ZdlPv>
    80001fb0:	00048513          	mv	a0,s1
    80001fb4:	0000b097          	auipc	ra,0xb
    80001fb8:	fd4080e7          	jalr	-44(ra) # 8000cf88 <_Unwind_Resume>

0000000080001fbc <_ZN14UserMainThread3runEv>:
    void run() override
    80001fbc:	ff010113          	addi	sp,sp,-16
    80001fc0:	00113423          	sd	ra,8(sp)
    80001fc4:	00813023          	sd	s0,0(sp)
    80001fc8:	01010413          	addi	s0,sp,16
        userMain();
    80001fcc:	00004097          	auipc	ra,0x4
    80001fd0:	d80080e7          	jalr	-640(ra) # 80005d4c <_Z8userMainv>
        userMainFinished = true;
    80001fd4:	00100793          	li	a5,1
    80001fd8:	0000a717          	auipc	a4,0xa
    80001fdc:	e4f70c23          	sb	a5,-424(a4) # 8000be30 <_ZL16userMainFinished>
    }
    80001fe0:	00813083          	ld	ra,8(sp)
    80001fe4:	00013403          	ld	s0,0(sp)
    80001fe8:	01010113          	addi	sp,sp,16
    80001fec:	00008067          	ret

0000000080001ff0 <_ZN14UserMainThreadD1Ev>:
class UserMainThread : public Thread
    80001ff0:	ff010113          	addi	sp,sp,-16
    80001ff4:	00113423          	sd	ra,8(sp)
    80001ff8:	00813023          	sd	s0,0(sp)
    80001ffc:	01010413          	addi	s0,sp,16
    80002000:	0000a797          	auipc	a5,0xa
    80002004:	8e878793          	addi	a5,a5,-1816 # 8000b8e8 <_ZTV14UserMainThread+0x10>
    80002008:	00f53023          	sd	a5,0(a0)
    8000200c:	00000097          	auipc	ra,0x0
    80002010:	064080e7          	jalr	100(ra) # 80002070 <_ZN6ThreadD1Ev>
    80002014:	00813083          	ld	ra,8(sp)
    80002018:	00013403          	ld	s0,0(sp)
    8000201c:	01010113          	addi	sp,sp,16
    80002020:	00008067          	ret

0000000080002024 <_ZN14UserMainThreadD0Ev>:
    80002024:	fe010113          	addi	sp,sp,-32
    80002028:	00113c23          	sd	ra,24(sp)
    8000202c:	00813823          	sd	s0,16(sp)
    80002030:	00913423          	sd	s1,8(sp)
    80002034:	02010413          	addi	s0,sp,32
    80002038:	00050493          	mv	s1,a0
    8000203c:	0000a797          	auipc	a5,0xa
    80002040:	8ac78793          	addi	a5,a5,-1876 # 8000b8e8 <_ZTV14UserMainThread+0x10>
    80002044:	00f53023          	sd	a5,0(a0)
    80002048:	00000097          	auipc	ra,0x0
    8000204c:	028080e7          	jalr	40(ra) # 80002070 <_ZN6ThreadD1Ev>
    80002050:	00048513          	mv	a0,s1
    80002054:	00000097          	auipc	ra,0x0
    80002058:	0dc080e7          	jalr	220(ra) # 80002130 <_ZdlPv>
    8000205c:	01813083          	ld	ra,24(sp)
    80002060:	01013403          	ld	s0,16(sp)
    80002064:	00813483          	ld	s1,8(sp)
    80002068:	02010113          	addi	sp,sp,32
    8000206c:	00008067          	ret

0000000080002070 <_ZN6ThreadD1Ev>:
    myHandle(nullptr),
    body(nullptr),
    arg(nullptr)
{}

Thread::~Thread()
    80002070:	ff010113          	addi	sp,sp,-16
    80002074:	00813423          	sd	s0,8(sp)
    80002078:	01010413          	addi	s0,sp,16
{
}
    8000207c:	00813403          	ld	s0,8(sp)
    80002080:	01010113          	addi	sp,sp,16
    80002084:	00008067          	ret

0000000080002088 <_ZN6Thread7wrapperEPv>:

void Thread::wrapper(void* arg)
{
    80002088:	ff010113          	addi	sp,sp,-16
    8000208c:	00113423          	sd	ra,8(sp)
    80002090:	00813023          	sd	s0,0(sp)
    80002094:	01010413          	addi	s0,sp,16
    Thread* thread = (Thread*)arg;
    if (thread->body)
    80002098:	01053783          	ld	a5,16(a0)
    8000209c:	00078e63          	beqz	a5,800020b8 <_ZN6Thread7wrapperEPv+0x30>
    {
        thread->body(thread->arg);
    800020a0:	01853503          	ld	a0,24(a0)
    800020a4:	000780e7          	jalr	a5
    }
    else
    {
        thread->run();
    }
}
    800020a8:	00813083          	ld	ra,8(sp)
    800020ac:	00013403          	ld	s0,0(sp)
    800020b0:	01010113          	addi	sp,sp,16
    800020b4:	00008067          	ret
        thread->run();
    800020b8:	00053783          	ld	a5,0(a0)
    800020bc:	0107b783          	ld	a5,16(a5)
    800020c0:	000780e7          	jalr	a5
}
    800020c4:	fe5ff06f          	j	800020a8 <_ZN6Thread7wrapperEPv+0x20>

00000000800020c8 <_ZN9SemaphoreD1Ev>:
    myHandle(nullptr)
{
    sem_open(&myHandle, init);
}

Semaphore::~Semaphore()
    800020c8:	0000a797          	auipc	a5,0xa
    800020cc:	8a078793          	addi	a5,a5,-1888 # 8000b968 <_ZTV9Semaphore+0x10>
    800020d0:	00f53023          	sd	a5,0(a0)
{
    if (myHandle) sem_close(myHandle);
    800020d4:	00853503          	ld	a0,8(a0)
    800020d8:	02050663          	beqz	a0,80002104 <_ZN9SemaphoreD1Ev+0x3c>
Semaphore::~Semaphore()
    800020dc:	ff010113          	addi	sp,sp,-16
    800020e0:	00113423          	sd	ra,8(sp)
    800020e4:	00813023          	sd	s0,0(sp)
    800020e8:	01010413          	addi	s0,sp,16
    if (myHandle) sem_close(myHandle);
    800020ec:	fffff097          	auipc	ra,0xfffff
    800020f0:	6c4080e7          	jalr	1732(ra) # 800017b0 <_Z9sem_closeP4_sem>
}
    800020f4:	00813083          	ld	ra,8(sp)
    800020f8:	00013403          	ld	s0,0(sp)
    800020fc:	01010113          	addi	sp,sp,16
    80002100:	00008067          	ret
    80002104:	00008067          	ret

0000000080002108 <_Znwm>:
{
    80002108:	ff010113          	addi	sp,sp,-16
    8000210c:	00113423          	sd	ra,8(sp)
    80002110:	00813023          	sd	s0,0(sp)
    80002114:	01010413          	addi	s0,sp,16
    return mem_alloc(size);
    80002118:	fffff097          	auipc	ra,0xfffff
    8000211c:	4ec080e7          	jalr	1260(ra) # 80001604 <_Z9mem_allocm>
}
    80002120:	00813083          	ld	ra,8(sp)
    80002124:	00013403          	ld	s0,0(sp)
    80002128:	01010113          	addi	sp,sp,16
    8000212c:	00008067          	ret

0000000080002130 <_ZdlPv>:
{
    80002130:	ff010113          	addi	sp,sp,-16
    80002134:	00113423          	sd	ra,8(sp)
    80002138:	00813023          	sd	s0,0(sp)
    8000213c:	01010413          	addi	s0,sp,16
    mem_free(ptr);
    80002140:	fffff097          	auipc	ra,0xfffff
    80002144:	4f8080e7          	jalr	1272(ra) # 80001638 <_Z8mem_freePv>
}
    80002148:	00813083          	ld	ra,8(sp)
    8000214c:	00013403          	ld	s0,0(sp)
    80002150:	01010113          	addi	sp,sp,16
    80002154:	00008067          	ret

0000000080002158 <_ZN6ThreadD0Ev>:
Thread::~Thread()
    80002158:	ff010113          	addi	sp,sp,-16
    8000215c:	00113423          	sd	ra,8(sp)
    80002160:	00813023          	sd	s0,0(sp)
    80002164:	01010413          	addi	s0,sp,16
}
    80002168:	00000097          	auipc	ra,0x0
    8000216c:	fc8080e7          	jalr	-56(ra) # 80002130 <_ZdlPv>
    80002170:	00813083          	ld	ra,8(sp)
    80002174:	00013403          	ld	s0,0(sp)
    80002178:	01010113          	addi	sp,sp,16
    8000217c:	00008067          	ret

0000000080002180 <_ZN9SemaphoreD0Ev>:
Semaphore::~Semaphore()
    80002180:	fe010113          	addi	sp,sp,-32
    80002184:	00113c23          	sd	ra,24(sp)
    80002188:	00813823          	sd	s0,16(sp)
    8000218c:	00913423          	sd	s1,8(sp)
    80002190:	02010413          	addi	s0,sp,32
    80002194:	00050493          	mv	s1,a0
}
    80002198:	00000097          	auipc	ra,0x0
    8000219c:	f30080e7          	jalr	-208(ra) # 800020c8 <_ZN9SemaphoreD1Ev>
    800021a0:	00048513          	mv	a0,s1
    800021a4:	00000097          	auipc	ra,0x0
    800021a8:	f8c080e7          	jalr	-116(ra) # 80002130 <_ZdlPv>
    800021ac:	01813083          	ld	ra,24(sp)
    800021b0:	01013403          	ld	s0,16(sp)
    800021b4:	00813483          	ld	s1,8(sp)
    800021b8:	02010113          	addi	sp,sp,32
    800021bc:	00008067          	ret

00000000800021c0 <_ZN7Console4getcEv>:
{
    800021c0:	ff010113          	addi	sp,sp,-16
    800021c4:	00113423          	sd	ra,8(sp)
    800021c8:	00813023          	sd	s0,0(sp)
    800021cc:	01010413          	addi	s0,sp,16
    return ::getc();
    800021d0:	fffff097          	auipc	ra,0xfffff
    800021d4:	768080e7          	jalr	1896(ra) # 80001938 <_Z4getcv>
}
    800021d8:	00813083          	ld	ra,8(sp)
    800021dc:	00013403          	ld	s0,0(sp)
    800021e0:	01010113          	addi	sp,sp,16
    800021e4:	00008067          	ret

00000000800021e8 <_ZN7Console4putcEc>:
{
    800021e8:	ff010113          	addi	sp,sp,-16
    800021ec:	00113423          	sd	ra,8(sp)
    800021f0:	00813023          	sd	s0,0(sp)
    800021f4:	01010413          	addi	s0,sp,16
    ::putc(c);
    800021f8:	fffff097          	auipc	ra,0xfffff
    800021fc:	71c080e7          	jalr	1820(ra) # 80001914 <_Z4putcc>
}
    80002200:	00813083          	ld	ra,8(sp)
    80002204:	00013403          	ld	s0,0(sp)
    80002208:	01010113          	addi	sp,sp,16
    8000220c:	00008067          	ret

0000000080002210 <_ZN6ThreadC1EPFvPvES0_>:
Thread::Thread(void (*body)(void*), void* arg) :
    80002210:	ff010113          	addi	sp,sp,-16
    80002214:	00813423          	sd	s0,8(sp)
    80002218:	01010413          	addi	s0,sp,16
    arg(arg)
    8000221c:	00009797          	auipc	a5,0x9
    80002220:	72478793          	addi	a5,a5,1828 # 8000b940 <_ZTV6Thread+0x10>
    80002224:	00f53023          	sd	a5,0(a0)
    80002228:	00053423          	sd	zero,8(a0)
    8000222c:	00b53823          	sd	a1,16(a0)
    80002230:	00c53c23          	sd	a2,24(a0)
{}
    80002234:	00813403          	ld	s0,8(sp)
    80002238:	01010113          	addi	sp,sp,16
    8000223c:	00008067          	ret

0000000080002240 <_ZN6ThreadC1Ev>:
Thread::Thread() :
    80002240:	ff010113          	addi	sp,sp,-16
    80002244:	00813423          	sd	s0,8(sp)
    80002248:	01010413          	addi	s0,sp,16
    arg(nullptr)
    8000224c:	00009797          	auipc	a5,0x9
    80002250:	6f478793          	addi	a5,a5,1780 # 8000b940 <_ZTV6Thread+0x10>
    80002254:	00f53023          	sd	a5,0(a0)
    80002258:	00053423          	sd	zero,8(a0)
    8000225c:	00053823          	sd	zero,16(a0)
    80002260:	00053c23          	sd	zero,24(a0)
{}
    80002264:	00813403          	ld	s0,8(sp)
    80002268:	01010113          	addi	sp,sp,16
    8000226c:	00008067          	ret

0000000080002270 <_ZN6Thread5startEv>:
    if (myHandle != nullptr) return -1;
    80002270:	00853783          	ld	a5,8(a0)
    80002274:	02079e63          	bnez	a5,800022b0 <_ZN6Thread5startEv+0x40>
{
    80002278:	ff010113          	addi	sp,sp,-16
    8000227c:	00113423          	sd	ra,8(sp)
    80002280:	00813023          	sd	s0,0(sp)
    80002284:	01010413          	addi	s0,sp,16
    return thread_create(&myHandle, Thread::wrapper, this);
    80002288:	00050613          	mv	a2,a0
    8000228c:	00000597          	auipc	a1,0x0
    80002290:	dfc58593          	addi	a1,a1,-516 # 80002088 <_ZN6Thread7wrapperEPv>
    80002294:	00850513          	addi	a0,a0,8
    80002298:	fffff097          	auipc	ra,0xfffff
    8000229c:	3d4080e7          	jalr	980(ra) # 8000166c <_Z13thread_createPP7_threadPFvPvES2_>
}
    800022a0:	00813083          	ld	ra,8(sp)
    800022a4:	00013403          	ld	s0,0(sp)
    800022a8:	01010113          	addi	sp,sp,16
    800022ac:	00008067          	ret
    if (myHandle != nullptr) return -1;
    800022b0:	fff00513          	li	a0,-1
}
    800022b4:	00008067          	ret

00000000800022b8 <_ZN6Thread8dispatchEv>:
{
    800022b8:	ff010113          	addi	sp,sp,-16
    800022bc:	00113423          	sd	ra,8(sp)
    800022c0:	00813023          	sd	s0,0(sp)
    800022c4:	01010413          	addi	s0,sp,16
    thread_dispatch();
    800022c8:	fffff097          	auipc	ra,0xfffff
    800022cc:	45c080e7          	jalr	1116(ra) # 80001724 <_Z15thread_dispatchv>
}
    800022d0:	00813083          	ld	ra,8(sp)
    800022d4:	00013403          	ld	s0,0(sp)
    800022d8:	01010113          	addi	sp,sp,16
    800022dc:	00008067          	ret

00000000800022e0 <_ZN6Thread5sleepEm>:
{
    800022e0:	ff010113          	addi	sp,sp,-16
    800022e4:	00113423          	sd	ra,8(sp)
    800022e8:	00813023          	sd	s0,0(sp)
    800022ec:	01010413          	addi	s0,sp,16
    return time_sleep(time);
    800022f0:	fffff097          	auipc	ra,0xfffff
    800022f4:	5fc080e7          	jalr	1532(ra) # 800018ec <_Z10time_sleepm>
}
    800022f8:	00813083          	ld	ra,8(sp)
    800022fc:	00013403          	ld	s0,0(sp)
    80002300:	01010113          	addi	sp,sp,16
    80002304:	00008067          	ret

0000000080002308 <_ZN14PeriodicThread15periodicWrapperEPv>:
    period(period)
{
}

void PeriodicThread::periodicWrapper(void* arg)
{
    80002308:	fe010113          	addi	sp,sp,-32
    8000230c:	00113c23          	sd	ra,24(sp)
    80002310:	00813823          	sd	s0,16(sp)
    80002314:	00913423          	sd	s1,8(sp)
    80002318:	02010413          	addi	s0,sp,32
    8000231c:	00050493          	mv	s1,a0
    PeriodicThread* thread = (PeriodicThread*)arg;
    while (thread->period != 0)
    80002320:	0204b783          	ld	a5,32(s1)
    80002324:	02078463          	beqz	a5,8000234c <_ZN14PeriodicThread15periodicWrapperEPv+0x44>
    {
        thread->periodicActivation();
    80002328:	0004b783          	ld	a5,0(s1)
    8000232c:	0187b783          	ld	a5,24(a5)
    80002330:	00048513          	mv	a0,s1
    80002334:	000780e7          	jalr	a5

        if (thread->period != 0)
    80002338:	0204b503          	ld	a0,32(s1)
    8000233c:	fe0502e3          	beqz	a0,80002320 <_ZN14PeriodicThread15periodicWrapperEPv+0x18>
        {
            thread->sleep(thread->period);
    80002340:	00000097          	auipc	ra,0x0
    80002344:	fa0080e7          	jalr	-96(ra) # 800022e0 <_ZN6Thread5sleepEm>
    80002348:	fd9ff06f          	j	80002320 <_ZN14PeriodicThread15periodicWrapperEPv+0x18>
        }
    }
}
    8000234c:	01813083          	ld	ra,24(sp)
    80002350:	01013403          	ld	s0,16(sp)
    80002354:	00813483          	ld	s1,8(sp)
    80002358:	02010113          	addi	sp,sp,32
    8000235c:	00008067          	ret

0000000080002360 <_ZN9SemaphoreC1Ej>:
Semaphore::Semaphore(unsigned init) :
    80002360:	ff010113          	addi	sp,sp,-16
    80002364:	00113423          	sd	ra,8(sp)
    80002368:	00813023          	sd	s0,0(sp)
    8000236c:	01010413          	addi	s0,sp,16
    myHandle(nullptr)
    80002370:	00009797          	auipc	a5,0x9
    80002374:	5f878793          	addi	a5,a5,1528 # 8000b968 <_ZTV9Semaphore+0x10>
    80002378:	00f53023          	sd	a5,0(a0)
    8000237c:	00053423          	sd	zero,8(a0)
    sem_open(&myHandle, init);
    80002380:	00850513          	addi	a0,a0,8
    80002384:	fffff097          	auipc	ra,0xfffff
    80002388:	3e4080e7          	jalr	996(ra) # 80001768 <_Z8sem_openPP4_semj>
}
    8000238c:	00813083          	ld	ra,8(sp)
    80002390:	00013403          	ld	s0,0(sp)
    80002394:	01010113          	addi	sp,sp,16
    80002398:	00008067          	ret

000000008000239c <_ZN9Semaphore4waitEv>:
{
    8000239c:	ff010113          	addi	sp,sp,-16
    800023a0:	00113423          	sd	ra,8(sp)
    800023a4:	00813023          	sd	s0,0(sp)
    800023a8:	01010413          	addi	s0,sp,16
    return sem_wait(myHandle);
    800023ac:	00853503          	ld	a0,8(a0)
    800023b0:	fffff097          	auipc	ra,0xfffff
    800023b4:	434080e7          	jalr	1076(ra) # 800017e4 <_Z8sem_waitP4_sem>
}
    800023b8:	00813083          	ld	ra,8(sp)
    800023bc:	00013403          	ld	s0,0(sp)
    800023c0:	01010113          	addi	sp,sp,16
    800023c4:	00008067          	ret

00000000800023c8 <_ZN9Semaphore6signalEv>:
{
    800023c8:	ff010113          	addi	sp,sp,-16
    800023cc:	00113423          	sd	ra,8(sp)
    800023d0:	00813023          	sd	s0,0(sp)
    800023d4:	01010413          	addi	s0,sp,16
    return sem_signal(myHandle);
    800023d8:	00853503          	ld	a0,8(a0)
    800023dc:	fffff097          	auipc	ra,0xfffff
    800023e0:	43c080e7          	jalr	1084(ra) # 80001818 <_Z10sem_signalP4_sem>
}
    800023e4:	00813083          	ld	ra,8(sp)
    800023e8:	00013403          	ld	s0,0(sp)
    800023ec:	01010113          	addi	sp,sp,16
    800023f0:	00008067          	ret

00000000800023f4 <_ZN14PeriodicThreadC1Em>:
PeriodicThread::PeriodicThread(time_t period) :
    800023f4:	fe010113          	addi	sp,sp,-32
    800023f8:	00113c23          	sd	ra,24(sp)
    800023fc:	00813823          	sd	s0,16(sp)
    80002400:	00913423          	sd	s1,8(sp)
    80002404:	01213023          	sd	s2,0(sp)
    80002408:	02010413          	addi	s0,sp,32
    8000240c:	00050493          	mv	s1,a0
    80002410:	00058913          	mv	s2,a1
    period(period)
    80002414:	00050613          	mv	a2,a0
    80002418:	00000597          	auipc	a1,0x0
    8000241c:	ef058593          	addi	a1,a1,-272 # 80002308 <_ZN14PeriodicThread15periodicWrapperEPv>
    80002420:	00000097          	auipc	ra,0x0
    80002424:	df0080e7          	jalr	-528(ra) # 80002210 <_ZN6ThreadC1EPFvPvES0_>
    80002428:	00009797          	auipc	a5,0x9
    8000242c:	4e878793          	addi	a5,a5,1256 # 8000b910 <_ZTV14PeriodicThread+0x10>
    80002430:	00f4b023          	sd	a5,0(s1)
    80002434:	0324b023          	sd	s2,32(s1)
}
    80002438:	01813083          	ld	ra,24(sp)
    8000243c:	01013403          	ld	s0,16(sp)
    80002440:	00813483          	ld	s1,8(sp)
    80002444:	00013903          	ld	s2,0(sp)
    80002448:	02010113          	addi	sp,sp,32
    8000244c:	00008067          	ret

0000000080002450 <_ZN14PeriodicThread9terminateEv>:

void PeriodicThread::terminate()
{
    80002450:	ff010113          	addi	sp,sp,-16
    80002454:	00813423          	sd	s0,8(sp)
    80002458:	01010413          	addi	s0,sp,16
    period = 0;
    8000245c:	02053023          	sd	zero,32(a0)
}
    80002460:	00813403          	ld	s0,8(sp)
    80002464:	01010113          	addi	sp,sp,16
    80002468:	00008067          	ret

000000008000246c <_ZN6Thread3runEv>:
    static void dispatch ();
    static int sleep (time_t);

protected:
    Thread ();
    virtual void run () {}
    8000246c:	ff010113          	addi	sp,sp,-16
    80002470:	00813423          	sd	s0,8(sp)
    80002474:	01010413          	addi	s0,sp,16
    80002478:	00813403          	ld	s0,8(sp)
    8000247c:	01010113          	addi	sp,sp,16
    80002480:	00008067          	ret

0000000080002484 <_ZN14PeriodicThread18periodicActivationEv>:

public:
    void terminate ();
protected:
    PeriodicThread (time_t period);
    virtual void periodicActivation () {}
    80002484:	ff010113          	addi	sp,sp,-16
    80002488:	00813423          	sd	s0,8(sp)
    8000248c:	01010413          	addi	s0,sp,16
    80002490:	00813403          	ld	s0,8(sp)
    80002494:	01010113          	addi	sp,sp,16
    80002498:	00008067          	ret

000000008000249c <_ZN14PeriodicThreadD1Ev>:
class PeriodicThread : public Thread {
    8000249c:	ff010113          	addi	sp,sp,-16
    800024a0:	00813423          	sd	s0,8(sp)
    800024a4:	01010413          	addi	s0,sp,16
    800024a8:	00009797          	auipc	a5,0x9
    800024ac:	46878793          	addi	a5,a5,1128 # 8000b910 <_ZTV14PeriodicThread+0x10>
    800024b0:	00f53023          	sd	a5,0(a0)
    800024b4:	00813403          	ld	s0,8(sp)
    800024b8:	01010113          	addi	sp,sp,16
    800024bc:	00008067          	ret

00000000800024c0 <_ZN14PeriodicThreadD0Ev>:
    800024c0:	ff010113          	addi	sp,sp,-16
    800024c4:	00113423          	sd	ra,8(sp)
    800024c8:	00813023          	sd	s0,0(sp)
    800024cc:	01010413          	addi	s0,sp,16
    800024d0:	00009797          	auipc	a5,0x9
    800024d4:	44078793          	addi	a5,a5,1088 # 8000b910 <_ZTV14PeriodicThread+0x10>
    800024d8:	00f53023          	sd	a5,0(a0)
    800024dc:	00000097          	auipc	ra,0x0
    800024e0:	c54080e7          	jalr	-940(ra) # 80002130 <_ZdlPv>
    800024e4:	00813083          	ld	ra,8(sp)
    800024e8:	00013403          	ld	s0,0(sp)
    800024ec:	01010113          	addi	sp,sp,16
    800024f0:	00008067          	ret

00000000800024f4 <_ZN10SleepQueueC1Ev>:
#include "../h/SleepQueue.hpp"
#include "../h/MemoryAllocator.hpp"
#include "../h/Scheduler.hpp"

SleepQueue::SleepQueue() : head(nullptr) {}
    800024f4:	ff010113          	addi	sp,sp,-16
    800024f8:	00813423          	sd	s0,8(sp)
    800024fc:	01010413          	addi	s0,sp,16
    80002500:	00053023          	sd	zero,0(a0)
    80002504:	00813403          	ld	s0,8(sp)
    80002508:	01010113          	addi	sp,sp,16
    8000250c:	00008067          	ret

0000000080002510 <_ZN10SleepQueue11getInstanceEv>:

SleepQueue& SleepQueue::getInstance()
{
    static SleepQueue instance;
    80002510:	0000a797          	auipc	a5,0xa
    80002514:	9287c783          	lbu	a5,-1752(a5) # 8000be38 <_ZGVZN10SleepQueue11getInstanceEvE8instance>
    80002518:	00078863          	beqz	a5,80002528 <_ZN10SleepQueue11getInstanceEv+0x18>
    return instance;
}
    8000251c:	0000a517          	auipc	a0,0xa
    80002520:	92450513          	addi	a0,a0,-1756 # 8000be40 <_ZZN10SleepQueue11getInstanceEvE8instance>
    80002524:	00008067          	ret
{
    80002528:	ff010113          	addi	sp,sp,-16
    8000252c:	00113423          	sd	ra,8(sp)
    80002530:	00813023          	sd	s0,0(sp)
    80002534:	01010413          	addi	s0,sp,16
    static SleepQueue instance;
    80002538:	0000a517          	auipc	a0,0xa
    8000253c:	90850513          	addi	a0,a0,-1784 # 8000be40 <_ZZN10SleepQueue11getInstanceEvE8instance>
    80002540:	00000097          	auipc	ra,0x0
    80002544:	fb4080e7          	jalr	-76(ra) # 800024f4 <_ZN10SleepQueueC1Ev>
    80002548:	00100793          	li	a5,1
    8000254c:	0000a717          	auipc	a4,0xa
    80002550:	8ef70623          	sb	a5,-1812(a4) # 8000be38 <_ZGVZN10SleepQueue11getInstanceEvE8instance>
}
    80002554:	0000a517          	auipc	a0,0xa
    80002558:	8ec50513          	addi	a0,a0,-1812 # 8000be40 <_ZZN10SleepQueue11getInstanceEvE8instance>
    8000255c:	00813083          	ld	ra,8(sp)
    80002560:	00013403          	ld	s0,0(sp)
    80002564:	01010113          	addi	sp,sp,16
    80002568:	00008067          	ret

000000008000256c <_ZN10SleepQueue12allocateNodeEP3TCBm>:

SleepQueue::SleepNode* SleepQueue::allocateNode(TCB* thread, time_t sleepTime)
{
    8000256c:	fe010113          	addi	sp,sp,-32
    80002570:	00113c23          	sd	ra,24(sp)
    80002574:	00813823          	sd	s0,16(sp)
    80002578:	00913423          	sd	s1,8(sp)
    8000257c:	01213023          	sd	s2,0(sp)
    80002580:	02010413          	addi	s0,sp,32
    80002584:	00058913          	mv	s2,a1
    80002588:	00060493          	mv	s1,a2
    size_t blocks = (sizeof(SleepNode) + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;

    SleepNode* node = (SleepNode*)MemoryAllocator::getInstance().mem_alloc(blocks);
    8000258c:	00000097          	auipc	ra,0x0
    80002590:	6c8080e7          	jalr	1736(ra) # 80002c54 <_ZN15MemoryAllocator11getInstanceEv>
    80002594:	00100593          	li	a1,1
    80002598:	00000097          	auipc	ra,0x0
    8000259c:	718080e7          	jalr	1816(ra) # 80002cb0 <_ZN15MemoryAllocator9mem_allocEm>
    if (node == nullptr) return nullptr;
    800025a0:	00050863          	beqz	a0,800025b0 <_ZN10SleepQueue12allocateNodeEP3TCBm+0x44>

    node->thread = thread;
    800025a4:	01253023          	sd	s2,0(a0)
    node->next = nullptr;
    800025a8:	00053823          	sd	zero,16(a0)
    node->relRemaining = sleepTime;
    800025ac:	00953423          	sd	s1,8(a0)

    return node;
}
    800025b0:	01813083          	ld	ra,24(sp)
    800025b4:	01013403          	ld	s0,16(sp)
    800025b8:	00813483          	ld	s1,8(sp)
    800025bc:	00013903          	ld	s2,0(sp)
    800025c0:	02010113          	addi	sp,sp,32
    800025c4:	00008067          	ret

00000000800025c8 <_ZN10SleepQueue3putEP3TCBm>:

int SleepQueue::put(TCB* thread, time_t sleepTime)
{
    if (thread == nullptr || sleepTime <= 0) return -1;
    800025c8:	0c058463          	beqz	a1,80002690 <_ZN10SleepQueue3putEP3TCBm+0xc8>
{
    800025cc:	fc010113          	addi	sp,sp,-64
    800025d0:	02113c23          	sd	ra,56(sp)
    800025d4:	02813823          	sd	s0,48(sp)
    800025d8:	02913423          	sd	s1,40(sp)
    800025dc:	03213023          	sd	s2,32(sp)
    800025e0:	01313c23          	sd	s3,24(sp)
    800025e4:	01413823          	sd	s4,16(sp)
    800025e8:	01513423          	sd	s5,8(sp)
    800025ec:	04010413          	addi	s0,sp,64
    800025f0:	00050a93          	mv	s5,a0
    800025f4:	00058a13          	mv	s4,a1
    800025f8:	00060913          	mv	s2,a2
    if (thread == nullptr || sleepTime <= 0) return -1;
    800025fc:	08060e63          	beqz	a2,80002698 <_ZN10SleepQueue3putEP3TCBm+0xd0>

    SleepNode* current = head, *prev = nullptr;
    80002600:	00053483          	ld	s1,0(a0)
    80002604:	00000993          	li	s3,0
    time_t remaining = sleepTime;
    while (current != nullptr && remaining > current->relRemaining)
    80002608:	00048e63          	beqz	s1,80002624 <_ZN10SleepQueue3putEP3TCBm+0x5c>
    8000260c:	0084b783          	ld	a5,8(s1)
    80002610:	0127fa63          	bgeu	a5,s2,80002624 <_ZN10SleepQueue3putEP3TCBm+0x5c>
    {
        remaining -= current->relRemaining;
    80002614:	40f90933          	sub	s2,s2,a5
        prev = current;
    80002618:	00048993          	mv	s3,s1
        current = current->next;
    8000261c:	0104b483          	ld	s1,16(s1)
    while (current != nullptr && remaining > current->relRemaining)
    80002620:	fe9ff06f          	j	80002608 <_ZN10SleepQueue3putEP3TCBm+0x40>
    }

    SleepNode* node = allocateNode(thread, remaining);
    80002624:	00090613          	mv	a2,s2
    80002628:	000a0593          	mv	a1,s4
    8000262c:	000a8513          	mv	a0,s5
    80002630:	00000097          	auipc	ra,0x0
    80002634:	f3c080e7          	jalr	-196(ra) # 8000256c <_ZN10SleepQueue12allocateNodeEP3TCBm>

    if (node == nullptr) return -1;
    80002638:	06050463          	beqz	a0,800026a0 <_ZN10SleepQueue3putEP3TCBm+0xd8>

    node->next = current;
    8000263c:	00953823          	sd	s1,16(a0)

    if (prev == nullptr) head = node;
    80002640:	04098463          	beqz	s3,80002688 <_ZN10SleepQueue3putEP3TCBm+0xc0>
    else prev->next = node;
    80002644:	00a9b823          	sd	a0,16(s3)

    if (current != nullptr) current->relRemaining -= remaining;
    80002648:	00048863          	beqz	s1,80002658 <_ZN10SleepQueue3putEP3TCBm+0x90>
    8000264c:	0084b603          	ld	a2,8(s1)
    80002650:	41260933          	sub	s2,a2,s2
    80002654:	0124b423          	sd	s2,8(s1)
        blocked = block;
    80002658:	00100793          	li	a5,1
    8000265c:	06fa0923          	sb	a5,114(s4)

    thread->setBlocked(true);

    return 0;
    80002660:	00000513          	li	a0,0
}
    80002664:	03813083          	ld	ra,56(sp)
    80002668:	03013403          	ld	s0,48(sp)
    8000266c:	02813483          	ld	s1,40(sp)
    80002670:	02013903          	ld	s2,32(sp)
    80002674:	01813983          	ld	s3,24(sp)
    80002678:	01013a03          	ld	s4,16(sp)
    8000267c:	00813a83          	ld	s5,8(sp)
    80002680:	04010113          	addi	sp,sp,64
    80002684:	00008067          	ret
    if (prev == nullptr) head = node;
    80002688:	00aab023          	sd	a0,0(s5)
    8000268c:	fbdff06f          	j	80002648 <_ZN10SleepQueue3putEP3TCBm+0x80>
    if (thread == nullptr || sleepTime <= 0) return -1;
    80002690:	fff00513          	li	a0,-1
}
    80002694:	00008067          	ret
    if (thread == nullptr || sleepTime <= 0) return -1;
    80002698:	fff00513          	li	a0,-1
    8000269c:	fc9ff06f          	j	80002664 <_ZN10SleepQueue3putEP3TCBm+0x9c>
    if (node == nullptr) return -1;
    800026a0:	fff00513          	li	a0,-1
    800026a4:	fc1ff06f          	j	80002664 <_ZN10SleepQueue3putEP3TCBm+0x9c>

00000000800026a8 <_ZN10SleepQueue4tickEv>:

void SleepQueue::tick()
{
    if (head == nullptr) return;
    800026a8:	00053783          	ld	a5,0(a0)
    800026ac:	08078e63          	beqz	a5,80002748 <_ZN10SleepQueue4tickEv+0xa0>
{
    800026b0:	fd010113          	addi	sp,sp,-48
    800026b4:	02113423          	sd	ra,40(sp)
    800026b8:	02813023          	sd	s0,32(sp)
    800026bc:	00913c23          	sd	s1,24(sp)
    800026c0:	01213823          	sd	s2,16(sp)
    800026c4:	01313423          	sd	s3,8(sp)
    800026c8:	03010413          	addi	s0,sp,48
    800026cc:	00050993          	mv	s3,a0

    if (head->relRemaining > 0) head->relRemaining --;
    800026d0:	0087b703          	ld	a4,8(a5)
    800026d4:	00070663          	beqz	a4,800026e0 <_ZN10SleepQueue4tickEv+0x38>
    800026d8:	fff70713          	addi	a4,a4,-1
    800026dc:	00e7b423          	sd	a4,8(a5)

    while (head != nullptr && head->relRemaining == 0)
    800026e0:	0009b483          	ld	s1,0(s3)
    800026e4:	04048463          	beqz	s1,8000272c <_ZN10SleepQueue4tickEv+0x84>
    800026e8:	0084b783          	ld	a5,8(s1)
    800026ec:	04079063          	bnez	a5,8000272c <_ZN10SleepQueue4tickEv+0x84>
    {
        SleepNode* current = head;
        head = head->next;
    800026f0:	0104b783          	ld	a5,16(s1)
    800026f4:	00f9b023          	sd	a5,0(s3)

        TCB* unblockedThread = current->thread;
    800026f8:	0004b903          	ld	s2,0(s1)
    800026fc:	06090923          	sb	zero,114(s2)
        unblockedThread->setBlocked(false);
        Scheduler::getInstance().put(unblockedThread);
    80002700:	fffff097          	auipc	ra,0xfffff
    80002704:	5f4080e7          	jalr	1524(ra) # 80001cf4 <_ZN9Scheduler11getInstanceEv>
    80002708:	00090593          	mv	a1,s2
    8000270c:	fffff097          	auipc	ra,0xfffff
    80002710:	644080e7          	jalr	1604(ra) # 80001d50 <_ZN9Scheduler3putEP3TCB>

        MemoryAllocator::getInstance().mem_free(current);
    80002714:	00000097          	auipc	ra,0x0
    80002718:	540080e7          	jalr	1344(ra) # 80002c54 <_ZN15MemoryAllocator11getInstanceEv>
    8000271c:	00048593          	mv	a1,s1
    80002720:	00000097          	auipc	ra,0x0
    80002724:	63c080e7          	jalr	1596(ra) # 80002d5c <_ZN15MemoryAllocator8mem_freeEPv>
    while (head != nullptr && head->relRemaining == 0)
    80002728:	fb9ff06f          	j	800026e0 <_ZN10SleepQueue4tickEv+0x38>
    }
}
    8000272c:	02813083          	ld	ra,40(sp)
    80002730:	02013403          	ld	s0,32(sp)
    80002734:	01813483          	ld	s1,24(sp)
    80002738:	01013903          	ld	s2,16(sp)
    8000273c:	00813983          	ld	s3,8(sp)
    80002740:	03010113          	addi	sp,sp,48
    80002744:	00008067          	ret
    80002748:	00008067          	ret

000000008000274c <_ZN3TCB8idleBodyEPv>:
    context.s10 = 0;
    context.s11 = 0;
}

void TCB::idleBody(void*)
{
    8000274c:	ff010113          	addi	sp,sp,-16
    80002750:	00813423          	sd	s0,8(sp)
    80002754:	01010413          	addi	s0,sp,16
    while (true)
    80002758:	0000006f          	j	80002758 <_ZN3TCB8idleBodyEPv+0xc>

000000008000275c <_ZN3TCBC1Ev>:
TCB::TCB() :
    8000275c:	ff010113          	addi	sp,sp,-16
    80002760:	00813423          	sd	s0,8(sp)
    80002764:	01010413          	addi	s0,sp,16
    timeSlice(DEFAULT_TIME_SLICE)
    80002768:	00053023          	sd	zero,0(a0)
    8000276c:	00053423          	sd	zero,8(a0)
    80002770:	00053823          	sd	zero,16(a0)
    80002774:	00053c23          	sd	zero,24(a0)
    80002778:	02053023          	sd	zero,32(a0)
    8000277c:	02053423          	sd	zero,40(a0)
    80002780:	02053823          	sd	zero,48(a0)
    80002784:	02053c23          	sd	zero,56(a0)
    80002788:	04053023          	sd	zero,64(a0)
    8000278c:	04053423          	sd	zero,72(a0)
    80002790:	04053823          	sd	zero,80(a0)
    80002794:	04053c23          	sd	zero,88(a0)
    80002798:	06053023          	sd	zero,96(a0)
    8000279c:	06053423          	sd	zero,104(a0)
    800027a0:	06050823          	sb	zero,112(a0)
    800027a4:	060508a3          	sb	zero,113(a0)
    800027a8:	06050923          	sb	zero,114(a0)
    800027ac:	060509a3          	sb	zero,115(a0)
    800027b0:	06053c23          	sd	zero,120(a0)
    800027b4:	08053023          	sd	zero,128(a0)
    800027b8:	08053423          	sd	zero,136(a0)
    800027bc:	00200793          	li	a5,2
    800027c0:	08f53823          	sd	a5,144(a0)
}
    800027c4:	00813403          	ld	s0,8(sp)
    800027c8:	01010113          	addi	sp,sp,16
    800027cc:	00008067          	ret

00000000800027d0 <_ZN3TCBC1EPFvPvES0_Pmb>:
TCB::TCB(Body body, void* arg, unsigned long* stack, bool kernelThread) :
    800027d0:	ff010113          	addi	sp,sp,-16
    800027d4:	00813423          	sd	s0,8(sp)
    800027d8:	01010413          	addi	s0,sp,16
    timeSlice(DEFAULT_TIME_SLICE)
    800027dc:	06e50823          	sb	a4,112(a0)
    800027e0:	060508a3          	sb	zero,113(a0)
    800027e4:	06050923          	sb	zero,114(a0)
    800027e8:	060509a3          	sb	zero,115(a0)
    800027ec:	06b53c23          	sd	a1,120(a0)
    800027f0:	08c53023          	sd	a2,128(a0)
    800027f4:	08d53423          	sd	a3,136(a0)
    800027f8:	00200793          	li	a5,2
    800027fc:	08f53823          	sd	a5,144(a0)
    context.ra = (unsigned long)&TCB::threadWrapper;
    80002800:	00000797          	auipc	a5,0x0
    80002804:	08078793          	addi	a5,a5,128 # 80002880 <_ZN3TCB13threadWrapperEv>
    80002808:	00f53023          	sd	a5,0(a0)
    context.sp = (unsigned long)stack & ~0xFUL;
    8000280c:	ff06f693          	andi	a3,a3,-16
    80002810:	00d53423          	sd	a3,8(a0)
    context.s0 = 0;
    80002814:	00053823          	sd	zero,16(a0)
    context.s1 = 0;
    80002818:	00053c23          	sd	zero,24(a0)
    context.s2 = 0;
    8000281c:	02053023          	sd	zero,32(a0)
    context.s3 = 0;
    80002820:	02053423          	sd	zero,40(a0)
    context.s4 = 0;
    80002824:	02053823          	sd	zero,48(a0)
    context.s5 = 0;
    80002828:	02053c23          	sd	zero,56(a0)
    context.s6 = 0;
    8000282c:	04053023          	sd	zero,64(a0)
    context.s7 = 0;
    80002830:	04053423          	sd	zero,72(a0)
    context.s8 = 0;
    80002834:	04053823          	sd	zero,80(a0)
    context.s9 = 0;
    80002838:	04053c23          	sd	zero,88(a0)
    context.s10 = 0;
    8000283c:	06053023          	sd	zero,96(a0)
    context.s11 = 0;
    80002840:	06053423          	sd	zero,104(a0)
}
    80002844:	00813403          	ld	s0,8(sp)
    80002848:	01010113          	addi	sp,sp,16
    8000284c:	00008067          	ret

0000000080002850 <_ZN3TCB10popSppSpieEv>:

    return 0;
}

void TCB::popSppSpie()
{
    80002850:	ff010113          	addi	sp,sp,-16
    80002854:	00813423          	sd	s0,8(sp)
    80002858:	01010413          	addi	s0,sp,16
    asm volatile ("csrw sepc, ra");
    8000285c:	14109073          	csrw	sepc,ra

    constexpr unsigned long SSTATUS_SPP = 1UL << 8;
    constexpr unsigned long SSTATUS_SPIE = 1UL << 5;

    asm volatile("csrc sstatus, %0" : : "r"(SSTATUS_SPP));
    80002860:	10000793          	li	a5,256
    80002864:	1007b073          	csrc	sstatus,a5
    asm volatile("csrs sstatus, %0" : : "r"(SSTATUS_SPIE));
    80002868:	02000793          	li	a5,32
    8000286c:	1007a073          	csrs	sstatus,a5

    asm volatile("sret");
    80002870:	10200073          	sret
}
    80002874:	00813403          	ld	s0,8(sp)
    80002878:	01010113          	addi	sp,sp,16
    8000287c:	00008067          	ret

0000000080002880 <_ZN3TCB13threadWrapperEv>:

void TCB::threadWrapper()
{
    80002880:	ff010113          	addi	sp,sp,-16
    80002884:	00113423          	sd	ra,8(sp)
    80002888:	00813023          	sd	s0,0(sp)
    8000288c:	01010413          	addi	s0,sp,16
    if (!TCB::running->isKernelThread()) popSppSpie();
    80002890:	00009797          	auipc	a5,0x9
    80002894:	5b87b783          	ld	a5,1464(a5) # 8000be48 <_ZN3TCB7runningE>
        return timeSlice;
    }

    bool isKernelThread() const
    {
        return kernelThread;
    80002898:	0707c783          	lbu	a5,112(a5)
    8000289c:	02078663          	beqz	a5,800028c8 <_ZN3TCB13threadWrapperEv+0x48>
    else
    {
        constexpr unsigned long SSTATUS_SIE = 1UL << 1;
        asm volatile("csrs sstatus, %0" : : "r"(SSTATUS_SIE));
    800028a0:	00200793          	li	a5,2
    800028a4:	1007a073          	csrs	sstatus,a5
    }

    running->body(running->arg);
    800028a8:	00009797          	auipc	a5,0x9
    800028ac:	5a07b783          	ld	a5,1440(a5) # 8000be48 <_ZN3TCB7runningE>
    800028b0:	0787b703          	ld	a4,120(a5)
    800028b4:	0807b503          	ld	a0,128(a5)
    800028b8:	000700e7          	jalr	a4
    thread_exit();
    800028bc:	fffff097          	auipc	ra,0xfffff
    800028c0:	e88080e7          	jalr	-376(ra) # 80001744 <_Z11thread_exitv>

    while (true) {}
    800028c4:	0000006f          	j	800028c4 <_ZN3TCB13threadWrapperEv+0x44>
    if (!TCB::running->isKernelThread()) popSppSpie();
    800028c8:	00000097          	auipc	ra,0x0
    800028cc:	f88080e7          	jalr	-120(ra) # 80002850 <_ZN3TCB10popSppSpieEv>
    800028d0:	fd9ff06f          	j	800028a8 <_ZN3TCB13threadWrapperEv+0x28>

00000000800028d4 <_ZN3TCB8dispatchEv>:
}

void TCB::dispatch()
{
    800028d4:	fe010113          	addi	sp,sp,-32
    800028d8:	00113c23          	sd	ra,24(sp)
    800028dc:	00813823          	sd	s0,16(sp)
    800028e0:	00913423          	sd	s1,8(sp)
    800028e4:	02010413          	addi	s0,sp,32
    TCB* old = running;
    800028e8:	00009797          	auipc	a5,0x9
    800028ec:	56078793          	addi	a5,a5,1376 # 8000be48 <_ZN3TCB7runningE>
    800028f0:	0007b483          	ld	s1,0(a5)

    if (old != idleThread && !old->isFinished() && !old->isBlocked())
    800028f4:	0087b783          	ld	a5,8(a5)
    800028f8:	00978a63          	beq	a5,s1,8000290c <_ZN3TCB8dispatchEv+0x38>
        return finished;
    800028fc:	0714c783          	lbu	a5,113(s1)
    80002900:	00079663          	bnez	a5,8000290c <_ZN3TCB8dispatchEv+0x38>
        return blocked;
    80002904:	0724c783          	lbu	a5,114(s1)
    80002908:	04078663          	beqz	a5,80002954 <_ZN3TCB8dispatchEv+0x80>
    {
        Scheduler::getInstance().put(old);
    }
    TCB* nextThread = Scheduler::getInstance().get();
    8000290c:	fffff097          	auipc	ra,0xfffff
    80002910:	3e8080e7          	jalr	1000(ra) # 80001cf4 <_ZN9Scheduler11getInstanceEv>
    80002914:	fffff097          	auipc	ra,0xfffff
    80002918:	4b4080e7          	jalr	1204(ra) # 80001dc8 <_ZN9Scheduler3getEv>
    8000291c:	00050593          	mv	a1,a0

    if (!nextThread) nextThread = idleThread;
    80002920:	04050663          	beqz	a0,8000296c <_ZN3TCB8dispatchEv+0x98>
    if (nextThread == nullptr || nextThread == old) return;
    80002924:	00058e63          	beqz	a1,80002940 <_ZN3TCB8dispatchEv+0x6c>
    80002928:	00958c63          	beq	a1,s1,80002940 <_ZN3TCB8dispatchEv+0x6c>

    running = nextThread;
    8000292c:	00009797          	auipc	a5,0x9
    80002930:	50b7be23          	sd	a1,1308(a5) # 8000be48 <_ZN3TCB7runningE>

    contextSwitch(old->getContext(), running->getContext());
    80002934:	00048513          	mv	a0,s1
    80002938:	ffffe097          	auipc	ra,0xffffe
    8000293c:	7cc080e7          	jalr	1996(ra) # 80001104 <contextSwitch>
}
    80002940:	01813083          	ld	ra,24(sp)
    80002944:	01013403          	ld	s0,16(sp)
    80002948:	00813483          	ld	s1,8(sp)
    8000294c:	02010113          	addi	sp,sp,32
    80002950:	00008067          	ret
        Scheduler::getInstance().put(old);
    80002954:	fffff097          	auipc	ra,0xfffff
    80002958:	3a0080e7          	jalr	928(ra) # 80001cf4 <_ZN9Scheduler11getInstanceEv>
    8000295c:	00048593          	mv	a1,s1
    80002960:	fffff097          	auipc	ra,0xfffff
    80002964:	3f0080e7          	jalr	1008(ra) # 80001d50 <_ZN9Scheduler3putEP3TCB>
    80002968:	fa5ff06f          	j	8000290c <_ZN3TCB8dispatchEv+0x38>
    if (!nextThread) nextThread = idleThread;
    8000296c:	00009597          	auipc	a1,0x9
    80002970:	4e45b583          	ld	a1,1252(a1) # 8000be50 <_ZN3TCB10idleThreadE>
    80002974:	fb1ff06f          	j	80002924 <_ZN3TCB8dispatchEv+0x50>

0000000080002978 <_ZN3TCBnwEm>:

void* TCB::operator new(size_t size)
{
    80002978:	fe010113          	addi	sp,sp,-32
    8000297c:	00113c23          	sd	ra,24(sp)
    80002980:	00813823          	sd	s0,16(sp)
    80002984:	00913423          	sd	s1,8(sp)
    80002988:	02010413          	addi	s0,sp,32
    size_t blocks =
        (size + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;
    8000298c:	03f50493          	addi	s1,a0,63
    size_t blocks =
    80002990:	0064d493          	srli	s1,s1,0x6

    return MemoryAllocator::getInstance().mem_alloc(blocks);
    80002994:	00000097          	auipc	ra,0x0
    80002998:	2c0080e7          	jalr	704(ra) # 80002c54 <_ZN15MemoryAllocator11getInstanceEv>
    8000299c:	00048593          	mv	a1,s1
    800029a0:	00000097          	auipc	ra,0x0
    800029a4:	310080e7          	jalr	784(ra) # 80002cb0 <_ZN15MemoryAllocator9mem_allocEm>
}
    800029a8:	01813083          	ld	ra,24(sp)
    800029ac:	01013403          	ld	s0,16(sp)
    800029b0:	00813483          	ld	s1,8(sp)
    800029b4:	02010113          	addi	sp,sp,32
    800029b8:	00008067          	ret

00000000800029bc <_ZN3TCB14initializeIdleEv>:
{
    800029bc:	fd010113          	addi	sp,sp,-48
    800029c0:	02113423          	sd	ra,40(sp)
    800029c4:	02813023          	sd	s0,32(sp)
    800029c8:	00913c23          	sd	s1,24(sp)
    800029cc:	01213823          	sd	s2,16(sp)
    800029d0:	01313423          	sd	s3,8(sp)
    800029d4:	03010413          	addi	s0,sp,48
    void* stackBase = MemoryAllocator::getInstance().mem_alloc(blocks);
    800029d8:	00000097          	auipc	ra,0x0
    800029dc:	27c080e7          	jalr	636(ra) # 80002c54 <_ZN15MemoryAllocator11getInstanceEv>
    800029e0:	04000593          	li	a1,64
    800029e4:	00000097          	auipc	ra,0x0
    800029e8:	2cc080e7          	jalr	716(ra) # 80002cb0 <_ZN15MemoryAllocator9mem_allocEm>
    if (stackBase == nullptr) return -1;
    800029ec:	08050263          	beqz	a0,80002a70 <_ZN3TCB14initializeIdleEv+0xb4>
    800029f0:	00050493          	mv	s1,a0
    unsigned long* stackTop = (unsigned long*)((char*)stackBase + DEFAULT_STACK_SIZE);
    800029f4:	000019b7          	lui	s3,0x1
    800029f8:	013509b3          	add	s3,a0,s3
    idleThread = new TCB(TCB::idleBody, nullptr, stackTop,true);
    800029fc:	09800513          	li	a0,152
    80002a00:	00000097          	auipc	ra,0x0
    80002a04:	f78080e7          	jalr	-136(ra) # 80002978 <_ZN3TCBnwEm>
    80002a08:	00050913          	mv	s2,a0
    80002a0c:	00100713          	li	a4,1
    80002a10:	00098693          	mv	a3,s3
    80002a14:	00000613          	li	a2,0
    80002a18:	00000597          	auipc	a1,0x0
    80002a1c:	d3458593          	addi	a1,a1,-716 # 8000274c <_ZN3TCB8idleBodyEPv>
    80002a20:	00000097          	auipc	ra,0x0
    80002a24:	db0080e7          	jalr	-592(ra) # 800027d0 <_ZN3TCBC1EPFvPvES0_Pmb>
    80002a28:	00009797          	auipc	a5,0x9
    80002a2c:	4327b423          	sd	s2,1064(a5) # 8000be50 <_ZN3TCB10idleThreadE>
    if (idleThread == nullptr)
    80002a30:	02090263          	beqz	s2,80002a54 <_ZN3TCB14initializeIdleEv+0x98>
    return 0;
    80002a34:	00000513          	li	a0,0
}
    80002a38:	02813083          	ld	ra,40(sp)
    80002a3c:	02013403          	ld	s0,32(sp)
    80002a40:	01813483          	ld	s1,24(sp)
    80002a44:	01013903          	ld	s2,16(sp)
    80002a48:	00813983          	ld	s3,8(sp)
    80002a4c:	03010113          	addi	sp,sp,48
    80002a50:	00008067          	ret
        MemoryAllocator::getInstance().mem_free(stackBase);
    80002a54:	00000097          	auipc	ra,0x0
    80002a58:	200080e7          	jalr	512(ra) # 80002c54 <_ZN15MemoryAllocator11getInstanceEv>
    80002a5c:	00048593          	mv	a1,s1
    80002a60:	00000097          	auipc	ra,0x0
    80002a64:	2fc080e7          	jalr	764(ra) # 80002d5c <_ZN15MemoryAllocator8mem_freeEPv>
        return -1;
    80002a68:	fff00513          	li	a0,-1
    80002a6c:	fcdff06f          	j	80002a38 <_ZN3TCB14initializeIdleEv+0x7c>
    if (stackBase == nullptr) return -1;
    80002a70:	fff00513          	li	a0,-1
    80002a74:	fc5ff06f          	j	80002a38 <_ZN3TCB14initializeIdleEv+0x7c>

0000000080002a78 <_ZN3TCBdlEPv>:

void TCB::operator delete(void* ptr)
{
    80002a78:	fe010113          	addi	sp,sp,-32
    80002a7c:	00113c23          	sd	ra,24(sp)
    80002a80:	00813823          	sd	s0,16(sp)
    80002a84:	00913423          	sd	s1,8(sp)
    80002a88:	02010413          	addi	s0,sp,32
    80002a8c:	00050493          	mv	s1,a0
    MemoryAllocator::getInstance().mem_free(ptr);
    80002a90:	00000097          	auipc	ra,0x0
    80002a94:	1c4080e7          	jalr	452(ra) # 80002c54 <_ZN15MemoryAllocator11getInstanceEv>
    80002a98:	00048593          	mv	a1,s1
    80002a9c:	00000097          	auipc	ra,0x0
    80002aa0:	2c0080e7          	jalr	704(ra) # 80002d5c <_ZN15MemoryAllocator8mem_freeEPv>
    80002aa4:	01813083          	ld	ra,24(sp)
    80002aa8:	01013403          	ld	s0,16(sp)
    80002aac:	00813483          	ld	s1,8(sp)
    80002ab0:	02010113          	addi	sp,sp,32
    80002ab4:	00008067          	ret

0000000080002ab8 <_ZN13ConsoleBufferC1Ev>:
#include "../h/ConsoleBuffer.hpp"

ConsoleBuffer::ConsoleBuffer() : head(0), tail(0), count(0) {}
    80002ab8:	ff010113          	addi	sp,sp,-16
    80002abc:	00813423          	sd	s0,8(sp)
    80002ac0:	01010413          	addi	s0,sp,16
    80002ac4:	10052023          	sw	zero,256(a0)
    80002ac8:	10052223          	sw	zero,260(a0)
    80002acc:	10052423          	sw	zero,264(a0)
    80002ad0:	00813403          	ld	s0,8(sp)
    80002ad4:	01010113          	addi	sp,sp,16
    80002ad8:	00008067          	ret

0000000080002adc <_ZNK13ConsoleBuffer7isEmptyEv>:

bool ConsoleBuffer::isEmpty() const
{
    80002adc:	ff010113          	addi	sp,sp,-16
    80002ae0:	00813423          	sd	s0,8(sp)
    80002ae4:	01010413          	addi	s0,sp,16
    return count == 0;
    80002ae8:	10852503          	lw	a0,264(a0)
}
    80002aec:	00153513          	seqz	a0,a0
    80002af0:	00813403          	ld	s0,8(sp)
    80002af4:	01010113          	addi	sp,sp,16
    80002af8:	00008067          	ret

0000000080002afc <_ZNK13ConsoleBuffer6isFullEv>:

bool ConsoleBuffer::isFull() const
{
    80002afc:	ff010113          	addi	sp,sp,-16
    80002b00:	00813423          	sd	s0,8(sp)
    80002b04:	01010413          	addi	s0,sp,16
    return count == BUFFER_SIZE;
    80002b08:	10852503          	lw	a0,264(a0)
    80002b0c:	f0050513          	addi	a0,a0,-256
}
    80002b10:	00153513          	seqz	a0,a0
    80002b14:	00813403          	ld	s0,8(sp)
    80002b18:	01010113          	addi	sp,sp,16
    80002b1c:	00008067          	ret

0000000080002b20 <_ZN13ConsoleBuffer3putEc>:

int ConsoleBuffer::put(char c)
{
    80002b20:	fe010113          	addi	sp,sp,-32
    80002b24:	00113c23          	sd	ra,24(sp)
    80002b28:	00813823          	sd	s0,16(sp)
    80002b2c:	00913423          	sd	s1,8(sp)
    80002b30:	01213023          	sd	s2,0(sp)
    80002b34:	02010413          	addi	s0,sp,32
    80002b38:	00050493          	mv	s1,a0
    80002b3c:	00058913          	mv	s2,a1
    if (isFull()) return -1;
    80002b40:	00000097          	auipc	ra,0x0
    80002b44:	fbc080e7          	jalr	-68(ra) # 80002afc <_ZNK13ConsoleBuffer6isFullEv>
    80002b48:	04051463          	bnez	a0,80002b90 <_ZN13ConsoleBuffer3putEc+0x70>

    buffer[tail] = c;
    80002b4c:	1044a783          	lw	a5,260(s1)
    80002b50:	02079713          	slli	a4,a5,0x20
    80002b54:	02075713          	srli	a4,a4,0x20
    80002b58:	00e48733          	add	a4,s1,a4
    80002b5c:	01270023          	sb	s2,0(a4)
    tail = (tail + 1) % BUFFER_SIZE;
    80002b60:	0017879b          	addiw	a5,a5,1
    80002b64:	0ff7f793          	andi	a5,a5,255
    80002b68:	10f4a223          	sw	a5,260(s1)
    count++;
    80002b6c:	1084a783          	lw	a5,264(s1)
    80002b70:	0017879b          	addiw	a5,a5,1
    80002b74:	10f4a423          	sw	a5,264(s1)
    return 0;
}
    80002b78:	01813083          	ld	ra,24(sp)
    80002b7c:	01013403          	ld	s0,16(sp)
    80002b80:	00813483          	ld	s1,8(sp)
    80002b84:	00013903          	ld	s2,0(sp)
    80002b88:	02010113          	addi	sp,sp,32
    80002b8c:	00008067          	ret
    if (isFull()) return -1;
    80002b90:	fff00513          	li	a0,-1
    80002b94:	fe5ff06f          	j	80002b78 <_ZN13ConsoleBuffer3putEc+0x58>

0000000080002b98 <_ZN13ConsoleBuffer3getERc>:

int ConsoleBuffer::get(char& c)
{
    80002b98:	fe010113          	addi	sp,sp,-32
    80002b9c:	00113c23          	sd	ra,24(sp)
    80002ba0:	00813823          	sd	s0,16(sp)
    80002ba4:	00913423          	sd	s1,8(sp)
    80002ba8:	01213023          	sd	s2,0(sp)
    80002bac:	02010413          	addi	s0,sp,32
    80002bb0:	00050493          	mv	s1,a0
    80002bb4:	00058913          	mv	s2,a1
    if (isEmpty()) return -1;
    80002bb8:	00000097          	auipc	ra,0x0
    80002bbc:	f24080e7          	jalr	-220(ra) # 80002adc <_ZNK13ConsoleBuffer7isEmptyEv>
    80002bc0:	04051463          	bnez	a0,80002c08 <_ZN13ConsoleBuffer3getERc+0x70>

    c = buffer[head];
    80002bc4:	1004e783          	lwu	a5,256(s1)
    80002bc8:	00f487b3          	add	a5,s1,a5
    80002bcc:	0007c783          	lbu	a5,0(a5)
    80002bd0:	00f90023          	sb	a5,0(s2)
    head = (head + 1) % BUFFER_SIZE;
    80002bd4:	1004a783          	lw	a5,256(s1)
    80002bd8:	0017879b          	addiw	a5,a5,1
    80002bdc:	0ff7f793          	andi	a5,a5,255
    80002be0:	10f4a023          	sw	a5,256(s1)
    count--;
    80002be4:	1084a783          	lw	a5,264(s1)
    80002be8:	fff7879b          	addiw	a5,a5,-1
    80002bec:	10f4a423          	sw	a5,264(s1)
    return 0;
}
    80002bf0:	01813083          	ld	ra,24(sp)
    80002bf4:	01013403          	ld	s0,16(sp)
    80002bf8:	00813483          	ld	s1,8(sp)
    80002bfc:	00013903          	ld	s2,0(sp)
    80002c00:	02010113          	addi	sp,sp,32
    80002c04:	00008067          	ret
    if (isEmpty()) return -1;
    80002c08:	fff00513          	li	a0,-1
    80002c0c:	fe5ff06f          	j	80002bf0 <_ZN13ConsoleBuffer3getERc+0x58>

0000000080002c10 <_ZN15MemoryAllocatorC1Ev>:
#include "../h/MemoryAllocator.hpp"

MemoryAllocator::MemoryAllocator() {
    80002c10:	ff010113          	addi	sp,sp,-16
    80002c14:	00813423          	sd	s0,8(sp)
    80002c18:	01010413          	addi	s0,sp,16
    freeHead = (FreeBlock*) HEAP_START_ADDR;
    80002c1c:	00009797          	auipc	a5,0x9
    80002c20:	f1c7b783          	ld	a5,-228(a5) # 8000bb38 <_GLOBAL_OFFSET_TABLE_+0x18>
    80002c24:	0007b783          	ld	a5,0(a5)
    80002c28:	00f53023          	sd	a5,0(a0)

    freeHead->size = (char*) HEAP_END_ADDR - (char*) HEAP_START_ADDR;
    80002c2c:	00009717          	auipc	a4,0x9
    80002c30:	f3c73703          	ld	a4,-196(a4) # 8000bb68 <_GLOBAL_OFFSET_TABLE_+0x48>
    80002c34:	00073703          	ld	a4,0(a4)
    80002c38:	40f70733          	sub	a4,a4,a5
    80002c3c:	00e7b423          	sd	a4,8(a5)
    freeHead->next = nullptr;
    80002c40:	00053783          	ld	a5,0(a0)
    80002c44:	0007b023          	sd	zero,0(a5)
}
    80002c48:	00813403          	ld	s0,8(sp)
    80002c4c:	01010113          	addi	sp,sp,16
    80002c50:	00008067          	ret

0000000080002c54 <_ZN15MemoryAllocator11getInstanceEv>:

MemoryAllocator& MemoryAllocator::getInstance() {

    static MemoryAllocator allocator;
    80002c54:	00009797          	auipc	a5,0x9
    80002c58:	20c7c783          	lbu	a5,524(a5) # 8000be60 <_ZGVZN15MemoryAllocator11getInstanceEvE9allocator>
    80002c5c:	00078863          	beqz	a5,80002c6c <_ZN15MemoryAllocator11getInstanceEv+0x18>
    return allocator;
}
    80002c60:	00009517          	auipc	a0,0x9
    80002c64:	20850513          	addi	a0,a0,520 # 8000be68 <_ZZN15MemoryAllocator11getInstanceEvE9allocator>
    80002c68:	00008067          	ret
MemoryAllocator& MemoryAllocator::getInstance() {
    80002c6c:	ff010113          	addi	sp,sp,-16
    80002c70:	00113423          	sd	ra,8(sp)
    80002c74:	00813023          	sd	s0,0(sp)
    80002c78:	01010413          	addi	s0,sp,16
    static MemoryAllocator allocator;
    80002c7c:	00009517          	auipc	a0,0x9
    80002c80:	1ec50513          	addi	a0,a0,492 # 8000be68 <_ZZN15MemoryAllocator11getInstanceEvE9allocator>
    80002c84:	00000097          	auipc	ra,0x0
    80002c88:	f8c080e7          	jalr	-116(ra) # 80002c10 <_ZN15MemoryAllocatorC1Ev>
    80002c8c:	00100793          	li	a5,1
    80002c90:	00009717          	auipc	a4,0x9
    80002c94:	1cf70823          	sb	a5,464(a4) # 8000be60 <_ZGVZN15MemoryAllocator11getInstanceEvE9allocator>
}
    80002c98:	00009517          	auipc	a0,0x9
    80002c9c:	1d050513          	addi	a0,a0,464 # 8000be68 <_ZZN15MemoryAllocator11getInstanceEvE9allocator>
    80002ca0:	00813083          	ld	ra,8(sp)
    80002ca4:	00013403          	ld	s0,0(sp)
    80002ca8:	01010113          	addi	sp,sp,16
    80002cac:	00008067          	ret

0000000080002cb0 <_ZN15MemoryAllocator9mem_allocEm>:

void* MemoryAllocator::mem_alloc(size_t size) {
    80002cb0:	ff010113          	addi	sp,sp,-16
    80002cb4:	00813423          	sd	s0,8(sp)
    80002cb8:	01010413          	addi	s0,sp,16
    if (size == 0) return nullptr;
    80002cbc:	08058c63          	beqz	a1,80002d54 <_ZN15MemoryAllocator9mem_allocEm+0xa4>
    80002cc0:	00050613          	mv	a2,a0
    size_t totalSize = size * MEM_BLOCK_SIZE + sizeof(FreeBlock);
    80002cc4:	00659593          	slli	a1,a1,0x6
    totalSize = (totalSize + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE * MEM_BLOCK_SIZE;
    80002cc8:	04058793          	addi	a5,a1,64

    FreeBlock* current = freeHead, *prev = nullptr;
    80002ccc:	00053503          	ld	a0,0(a0)
    80002cd0:	00000693          	li	a3,0
    while (current != nullptr && current->size < totalSize)
    80002cd4:	00050c63          	beqz	a0,80002cec <_ZN15MemoryAllocator9mem_allocEm+0x3c>
    80002cd8:	00853703          	ld	a4,8(a0)
    80002cdc:	00f77863          	bgeu	a4,a5,80002cec <_ZN15MemoryAllocator9mem_allocEm+0x3c>
    {
        prev = current;
    80002ce0:	00050693          	mv	a3,a0
        current = current->next;
    80002ce4:	00053503          	ld	a0,0(a0)
    while (current != nullptr && current->size < totalSize)
    80002ce8:	fedff06f          	j	80002cd4 <_ZN15MemoryAllocator9mem_allocEm+0x24>
    }

    if (current == nullptr) return nullptr;
    80002cec:	02050c63          	beqz	a0,80002d24 <_ZN15MemoryAllocator9mem_allocEm+0x74>

    size_t rest = current->size - totalSize;
    80002cf0:	00853703          	ld	a4,8(a0)
    80002cf4:	40f70733          	sub	a4,a4,a5
    if (rest >= MEM_BLOCK_SIZE + sizeof(FreeBlock))
    80002cf8:	04f00593          	li	a1,79
    80002cfc:	02e5fe63          	bgeu	a1,a4,80002d38 <_ZN15MemoryAllocator9mem_allocEm+0x88>
    {
        FreeBlock* newBlock = (FreeBlock*)((char*)current + totalSize);
    80002d00:	00f505b3          	add	a1,a0,a5
        newBlock->size = rest;
    80002d04:	00e5b423          	sd	a4,8(a1)
        newBlock->next = current->next;
    80002d08:	00053703          	ld	a4,0(a0)
    80002d0c:	00e5b023          	sd	a4,0(a1)

        if (prev == nullptr) freeHead = newBlock;
    80002d10:	02068063          	beqz	a3,80002d30 <_ZN15MemoryAllocator9mem_allocEm+0x80>
        else prev->next = newBlock;
    80002d14:	00b6b023          	sd	a1,0(a3)

        current->size = totalSize;
    80002d18:	00f53423          	sd	a5,8(a0)
    {
        if (prev == nullptr) freeHead = current->next;
        else prev->next = current->next;
    }

    current->next = nullptr;
    80002d1c:	00053023          	sd	zero,0(a0)
    return (char*)current + sizeof(FreeBlock);
    80002d20:	01050513          	addi	a0,a0,16
}
    80002d24:	00813403          	ld	s0,8(sp)
    80002d28:	01010113          	addi	sp,sp,16
    80002d2c:	00008067          	ret
        if (prev == nullptr) freeHead = newBlock;
    80002d30:	00b63023          	sd	a1,0(a2)
    80002d34:	fe5ff06f          	j	80002d18 <_ZN15MemoryAllocator9mem_allocEm+0x68>
        if (prev == nullptr) freeHead = current->next;
    80002d38:	00068863          	beqz	a3,80002d48 <_ZN15MemoryAllocator9mem_allocEm+0x98>
        else prev->next = current->next;
    80002d3c:	00053783          	ld	a5,0(a0)
    80002d40:	00f6b023          	sd	a5,0(a3)
    80002d44:	fd9ff06f          	j	80002d1c <_ZN15MemoryAllocator9mem_allocEm+0x6c>
        if (prev == nullptr) freeHead = current->next;
    80002d48:	00053783          	ld	a5,0(a0)
    80002d4c:	00f63023          	sd	a5,0(a2)
    80002d50:	fcdff06f          	j	80002d1c <_ZN15MemoryAllocator9mem_allocEm+0x6c>
    if (size == 0) return nullptr;
    80002d54:	00000513          	li	a0,0
    80002d58:	fcdff06f          	j	80002d24 <_ZN15MemoryAllocator9mem_allocEm+0x74>

0000000080002d5c <_ZN15MemoryAllocator8mem_freeEPv>:



int MemoryAllocator::mem_free(void* ptr) {
    80002d5c:	ff010113          	addi	sp,sp,-16
    80002d60:	00813423          	sd	s0,8(sp)
    80002d64:	01010413          	addi	s0,sp,16
    if (ptr == nullptr) return -1;
    80002d68:	0a058063          	beqz	a1,80002e08 <_ZN15MemoryAllocator8mem_freeEPv+0xac>

    FreeBlock* block = (FreeBlock*)((char*)ptr - sizeof(FreeBlock));
    80002d6c:	ff058693          	addi	a3,a1,-16
    FreeBlock* current = freeHead, *prev = nullptr;
    80002d70:	00053783          	ld	a5,0(a0)
    80002d74:	00000713          	li	a4,0
    while (current != nullptr && (char*)current < (char*)block)
    80002d78:	00078a63          	beqz	a5,80002d8c <_ZN15MemoryAllocator8mem_freeEPv+0x30>
    80002d7c:	00d7f863          	bgeu	a5,a3,80002d8c <_ZN15MemoryAllocator8mem_freeEPv+0x30>
    {
        prev = current;
    80002d80:	00078713          	mv	a4,a5
        current = current->next;
    80002d84:	0007b783          	ld	a5,0(a5)
    while (current != nullptr && (char*)current < (char*)block)
    80002d88:	ff1ff06f          	j	80002d78 <_ZN15MemoryAllocator8mem_freeEPv+0x1c>
    }

    if (prev == nullptr)
    80002d8c:	02070e63          	beqz	a4,80002dc8 <_ZN15MemoryAllocator8mem_freeEPv+0x6c>
        block->next = current;
        freeHead = block;
    }
    else
    {
        block->next = current;
    80002d90:	fef5b823          	sd	a5,-16(a1)
        prev->next = block;
    80002d94:	00d73023          	sd	a3,0(a4)
    }

    if (current != nullptr && (char*)block + block->size == (char*)current)
    80002d98:	00078863          	beqz	a5,80002da8 <_ZN15MemoryAllocator8mem_freeEPv+0x4c>
    80002d9c:	ff85b603          	ld	a2,-8(a1)
    80002da0:	00c68533          	add	a0,a3,a2
    80002da4:	02f50863          	beq	a0,a5,80002dd4 <_ZN15MemoryAllocator8mem_freeEPv+0x78>
    {
        block->size += current->size;
        block->next = current->next;
    }
    if (prev != nullptr && (char*)prev + prev->size == (char*)block)
    80002da8:	06070463          	beqz	a4,80002e10 <_ZN15MemoryAllocator8mem_freeEPv+0xb4>
    80002dac:	00873783          	ld	a5,8(a4)
    80002db0:	00f70633          	add	a2,a4,a5
    80002db4:	02d60c63          	beq	a2,a3,80002dec <_ZN15MemoryAllocator8mem_freeEPv+0x90>
    {
        prev->size += block->size;
        prev->next = block->next;
    }

    return 0;
    80002db8:	00000513          	li	a0,0
}
    80002dbc:	00813403          	ld	s0,8(sp)
    80002dc0:	01010113          	addi	sp,sp,16
    80002dc4:	00008067          	ret
        block->next = current;
    80002dc8:	fef5b823          	sd	a5,-16(a1)
        freeHead = block;
    80002dcc:	00d53023          	sd	a3,0(a0)
    80002dd0:	fc9ff06f          	j	80002d98 <_ZN15MemoryAllocator8mem_freeEPv+0x3c>
        block->size += current->size;
    80002dd4:	0087b503          	ld	a0,8(a5)
    80002dd8:	00a60633          	add	a2,a2,a0
    80002ddc:	fec5bc23          	sd	a2,-8(a1)
        block->next = current->next;
    80002de0:	0007b783          	ld	a5,0(a5)
    80002de4:	fef5b823          	sd	a5,-16(a1)
    80002de8:	fc1ff06f          	j	80002da8 <_ZN15MemoryAllocator8mem_freeEPv+0x4c>
        prev->size += block->size;
    80002dec:	ff85b683          	ld	a3,-8(a1)
    80002df0:	00d787b3          	add	a5,a5,a3
    80002df4:	00f73423          	sd	a5,8(a4)
        prev->next = block->next;
    80002df8:	ff05b783          	ld	a5,-16(a1)
    80002dfc:	00f73023          	sd	a5,0(a4)
    return 0;
    80002e00:	00000513          	li	a0,0
    80002e04:	fb9ff06f          	j	80002dbc <_ZN15MemoryAllocator8mem_freeEPv+0x60>
    if (ptr == nullptr) return -1;
    80002e08:	fff00513          	li	a0,-1
    80002e0c:	fb1ff06f          	j	80002dbc <_ZN15MemoryAllocator8mem_freeEPv+0x60>
    return 0;
    80002e10:	00000513          	li	a0,0
    80002e14:	fa9ff06f          	j	80002dbc <_ZN15MemoryAllocator8mem_freeEPv+0x60>

0000000080002e18 <_ZN10KSemaphoreC1Ej>:
#include "../h/KSemaphore.hpp"

KSemaphore::KSemaphore(unsigned init) :
    80002e18:	ff010113          	addi	sp,sp,-16
    80002e1c:	00813423          	sd	s0,8(sp)
    80002e20:	01010413          	addi	s0,sp,16
    value((int)init),
    closed(false),
    head(nullptr),
    tail(nullptr)
    80002e24:	00b52023          	sw	a1,0(a0)
    80002e28:	00050223          	sb	zero,4(a0)
    80002e2c:	00053423          	sd	zero,8(a0)
    80002e30:	00053823          	sd	zero,16(a0)
{}
    80002e34:	00813403          	ld	s0,8(sp)
    80002e38:	01010113          	addi	sp,sp,16
    80002e3c:	00008067          	ret

0000000080002e40 <_ZN10KSemaphorenwEm>:

void* KSemaphore::operator new(size_t size) {
    80002e40:	fe010113          	addi	sp,sp,-32
    80002e44:	00113c23          	sd	ra,24(sp)
    80002e48:	00813823          	sd	s0,16(sp)
    80002e4c:	00913423          	sd	s1,8(sp)
    80002e50:	02010413          	addi	s0,sp,32
    size_t blocks =
        (size + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;
    80002e54:	03f50493          	addi	s1,a0,63
    size_t blocks =
    80002e58:	0064d493          	srli	s1,s1,0x6

    return MemoryAllocator::getInstance().mem_alloc(blocks);
    80002e5c:	00000097          	auipc	ra,0x0
    80002e60:	df8080e7          	jalr	-520(ra) # 80002c54 <_ZN15MemoryAllocator11getInstanceEv>
    80002e64:	00048593          	mv	a1,s1
    80002e68:	00000097          	auipc	ra,0x0
    80002e6c:	e48080e7          	jalr	-440(ra) # 80002cb0 <_ZN15MemoryAllocator9mem_allocEm>
}
    80002e70:	01813083          	ld	ra,24(sp)
    80002e74:	01013403          	ld	s0,16(sp)
    80002e78:	00813483          	ld	s1,8(sp)
    80002e7c:	02010113          	addi	sp,sp,32
    80002e80:	00008067          	ret

0000000080002e84 <_ZN10KSemaphoredlEPv>:

void KSemaphore::operator delete(void* ptr){
    80002e84:	fe010113          	addi	sp,sp,-32
    80002e88:	00113c23          	sd	ra,24(sp)
    80002e8c:	00813823          	sd	s0,16(sp)
    80002e90:	00913423          	sd	s1,8(sp)
    80002e94:	02010413          	addi	s0,sp,32
    80002e98:	00050493          	mv	s1,a0
    MemoryAllocator::getInstance().mem_free(ptr);
    80002e9c:	00000097          	auipc	ra,0x0
    80002ea0:	db8080e7          	jalr	-584(ra) # 80002c54 <_ZN15MemoryAllocator11getInstanceEv>
    80002ea4:	00048593          	mv	a1,s1
    80002ea8:	00000097          	auipc	ra,0x0
    80002eac:	eb4080e7          	jalr	-332(ra) # 80002d5c <_ZN15MemoryAllocator8mem_freeEPv>
}
    80002eb0:	01813083          	ld	ra,24(sp)
    80002eb4:	01013403          	ld	s0,16(sp)
    80002eb8:	00813483          	ld	s1,8(sp)
    80002ebc:	02010113          	addi	sp,sp,32
    80002ec0:	00008067          	ret

0000000080002ec4 <_ZN10KSemaphore5blockEj>:

int KSemaphore::block(unsigned n)
{
    80002ec4:	fd010113          	addi	sp,sp,-48
    80002ec8:	02113423          	sd	ra,40(sp)
    80002ecc:	02813023          	sd	s0,32(sp)
    80002ed0:	00913c23          	sd	s1,24(sp)
    80002ed4:	01213823          	sd	s2,16(sp)
    80002ed8:	01313423          	sd	s3,8(sp)
    80002edc:	03010413          	addi	s0,sp,48
        return running;
    80002ee0:	00009797          	auipc	a5,0x9
    80002ee4:	c807b783          	ld	a5,-896(a5) # 8000bb60 <_GLOBAL_OFFSET_TABLE_+0x40>
    80002ee8:	0007b983          	ld	s3,0(a5)
    TCB* running = TCB::getRunning();
    if (!running) return -1;
    80002eec:	08098063          	beqz	s3,80002f6c <_ZN10KSemaphore5blockEj+0xa8>
    80002ef0:	00050493          	mv	s1,a0
    80002ef4:	00058913          	mv	s2,a1

    size_t blocks = (sizeof(Node) + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;
    Node* node = (Node*)MemoryAllocator::getInstance().mem_alloc(blocks);
    80002ef8:	00000097          	auipc	ra,0x0
    80002efc:	d5c080e7          	jalr	-676(ra) # 80002c54 <_ZN15MemoryAllocator11getInstanceEv>
    80002f00:	00100593          	li	a1,1
    80002f04:	00000097          	auipc	ra,0x0
    80002f08:	dac080e7          	jalr	-596(ra) # 80002cb0 <_ZN15MemoryAllocator9mem_allocEm>

    if (!node) return -1;
    80002f0c:	06050463          	beqz	a0,80002f74 <_ZN10KSemaphore5blockEj+0xb0>
    node->thread = running;
    80002f10:	01353023          	sd	s3,0(a0)
    node->requested = n;
    80002f14:	01252423          	sw	s2,8(a0)
    node->next = nullptr;
    80002f18:	00053823          	sd	zero,16(a0)

    if (!head) head = tail = node;
    80002f1c:	0084b783          	ld	a5,8(s1)
    80002f20:	04078063          	beqz	a5,80002f60 <_ZN10KSemaphore5blockEj+0x9c>
    else
    {
        tail->next = node;
    80002f24:	0104b783          	ld	a5,16(s1)
    80002f28:	00a7b823          	sd	a0,16(a5)
        tail = node;
    80002f2c:	00a4b823          	sd	a0,16(s1)
        blocked = block;
    80002f30:	00100793          	li	a5,1
    80002f34:	06f98923          	sb	a5,114(s3) # 1072 <_entry-0x7fffef8e>
    }

    running->setBlocked(true);
    TCB::dispatch();
    80002f38:	00000097          	auipc	ra,0x0
    80002f3c:	99c080e7          	jalr	-1636(ra) # 800028d4 <_ZN3TCB8dispatchEv>
    return 0;
    80002f40:	00000513          	li	a0,0
}
    80002f44:	02813083          	ld	ra,40(sp)
    80002f48:	02013403          	ld	s0,32(sp)
    80002f4c:	01813483          	ld	s1,24(sp)
    80002f50:	01013903          	ld	s2,16(sp)
    80002f54:	00813983          	ld	s3,8(sp)
    80002f58:	03010113          	addi	sp,sp,48
    80002f5c:	00008067          	ret
    if (!head) head = tail = node;
    80002f60:	00a4b823          	sd	a0,16(s1)
    80002f64:	00a4b423          	sd	a0,8(s1)
    80002f68:	fc9ff06f          	j	80002f30 <_ZN10KSemaphore5blockEj+0x6c>
    if (!running) return -1;
    80002f6c:	fff00513          	li	a0,-1
    80002f70:	fd5ff06f          	j	80002f44 <_ZN10KSemaphore5blockEj+0x80>
    if (!node) return -1;
    80002f74:	fff00513          	li	a0,-1
    80002f78:	fcdff06f          	j	80002f44 <_ZN10KSemaphore5blockEj+0x80>

0000000080002f7c <_ZN10KSemaphore7unblockEv>:

TCB* KSemaphore::unblock()
{
    80002f7c:	fe010113          	addi	sp,sp,-32
    80002f80:	00113c23          	sd	ra,24(sp)
    80002f84:	00813823          	sd	s0,16(sp)
    80002f88:	00913423          	sd	s1,8(sp)
    80002f8c:	01213023          	sd	s2,0(sp)
    80002f90:	02010413          	addi	s0,sp,32
    if (!head) return nullptr;
    80002f94:	00853483          	ld	s1,8(a0)
    80002f98:	06048463          	beqz	s1,80003000 <_ZN10KSemaphore7unblockEv+0x84>
    Node* first = head;

    if (!head->next)
    80002f9c:	0104b783          	ld	a5,16(s1)
    80002fa0:	04078c63          	beqz	a5,80002ff8 <_ZN10KSemaphore7unblockEv+0x7c>
    {
        tail = nullptr;
    }
    head = head->next;
    80002fa4:	0104b783          	ld	a5,16(s1)
    80002fa8:	00f53423          	sd	a5,8(a0)
    TCB* released = first->thread;
    80002fac:	0004b903          	ld	s2,0(s1)
    80002fb0:	06090923          	sb	zero,114(s2)
    released->setBlocked(false);
    Scheduler::getInstance().put(released);
    80002fb4:	fffff097          	auipc	ra,0xfffff
    80002fb8:	d40080e7          	jalr	-704(ra) # 80001cf4 <_ZN9Scheduler11getInstanceEv>
    80002fbc:	00090593          	mv	a1,s2
    80002fc0:	fffff097          	auipc	ra,0xfffff
    80002fc4:	d90080e7          	jalr	-624(ra) # 80001d50 <_ZN9Scheduler3putEP3TCB>

    MemoryAllocator::getInstance().mem_free(first);
    80002fc8:	00000097          	auipc	ra,0x0
    80002fcc:	c8c080e7          	jalr	-884(ra) # 80002c54 <_ZN15MemoryAllocator11getInstanceEv>
    80002fd0:	00048593          	mv	a1,s1
    80002fd4:	00000097          	auipc	ra,0x0
    80002fd8:	d88080e7          	jalr	-632(ra) # 80002d5c <_ZN15MemoryAllocator8mem_freeEPv>

    return released;
}
    80002fdc:	00090513          	mv	a0,s2
    80002fe0:	01813083          	ld	ra,24(sp)
    80002fe4:	01013403          	ld	s0,16(sp)
    80002fe8:	00813483          	ld	s1,8(sp)
    80002fec:	00013903          	ld	s2,0(sp)
    80002ff0:	02010113          	addi	sp,sp,32
    80002ff4:	00008067          	ret
        tail = nullptr;
    80002ff8:	00053823          	sd	zero,16(a0)
    80002ffc:	fa9ff06f          	j	80002fa4 <_ZN10KSemaphore7unblockEv+0x28>
    if (!head) return nullptr;
    80003000:	00048913          	mv	s2,s1
    80003004:	fd9ff06f          	j	80002fdc <_ZN10KSemaphore7unblockEv+0x60>

0000000080003008 <_ZN10KSemaphore5closeEv>:
    return wait_n(1);
}

int KSemaphore::close()
{
    if (closed) return -1;
    80003008:	00454783          	lbu	a5,4(a0)
    8000300c:	04079863          	bnez	a5,8000305c <_ZN10KSemaphore5closeEv+0x54>
{
    80003010:	fe010113          	addi	sp,sp,-32
    80003014:	00113c23          	sd	ra,24(sp)
    80003018:	00813823          	sd	s0,16(sp)
    8000301c:	00913423          	sd	s1,8(sp)
    80003020:	02010413          	addi	s0,sp,32
    80003024:	00050493          	mv	s1,a0

    closed = true;
    80003028:	00100793          	li	a5,1
    8000302c:	00f50223          	sb	a5,4(a0)

    while (head)
    80003030:	0084b783          	ld	a5,8(s1)
    80003034:	02078863          	beqz	a5,80003064 <_ZN10KSemaphore5closeEv+0x5c>
    {
        TCB* thread = head->thread;
    80003038:	0007b783          	ld	a5,0(a5)
        waitError = value;
    8000303c:	00100713          	li	a4,1
    80003040:	06e789a3          	sb	a4,115(a5)
        thread->setWaitError(true);

        if (unblock() == nullptr)
    80003044:	00048513          	mv	a0,s1
    80003048:	00000097          	auipc	ra,0x0
    8000304c:	f34080e7          	jalr	-204(ra) # 80002f7c <_ZN10KSemaphore7unblockEv>
    80003050:	fe0510e3          	bnez	a0,80003030 <_ZN10KSemaphore5closeEv+0x28>
        {
            return -1;
    80003054:	fff00513          	li	a0,-1
    80003058:	0100006f          	j	80003068 <_ZN10KSemaphore5closeEv+0x60>
    if (closed) return -1;
    8000305c:	fff00513          	li	a0,-1
        }
    }

    return 0;
}
    80003060:	00008067          	ret
    return 0;
    80003064:	00000513          	li	a0,0
}
    80003068:	01813083          	ld	ra,24(sp)
    8000306c:	01013403          	ld	s0,16(sp)
    80003070:	00813483          	ld	s1,8(sp)
    80003074:	02010113          	addi	sp,sp,32
    80003078:	00008067          	ret

000000008000307c <_ZN10KSemaphore6wait_nEj>:

int KSemaphore::wait_n(unsigned n)
{
    if (closed) return -1;
    8000307c:	00454783          	lbu	a5,4(a0)
    80003080:	06079c63          	bnez	a5,800030f8 <_ZN10KSemaphore6wait_nEj+0x7c>
    if (n == 0) return -1;
    80003084:	06058e63          	beqz	a1,80003100 <_ZN10KSemaphore6wait_nEj+0x84>

    if (value >= (int)n)
    80003088:	00052783          	lw	a5,0(a0)
    8000308c:	0005871b          	sext.w	a4,a1
    80003090:	00e7ca63          	blt	a5,a4,800030a4 <_ZN10KSemaphore6wait_nEj+0x28>
    {
        value -= (int)n;
    80003094:	40e787bb          	subw	a5,a5,a4
    80003098:	00f52023          	sw	a5,0(a0)
        running->setWaitError(false);
        if (block(n) < 0) return -1;
        if (running->getWaitError()) return -1;
    }

    return 0;
    8000309c:	00000513          	li	a0,0
    800030a0:	00008067          	ret
{
    800030a4:	fe010113          	addi	sp,sp,-32
    800030a8:	00113c23          	sd	ra,24(sp)
    800030ac:	00813823          	sd	s0,16(sp)
    800030b0:	00913423          	sd	s1,8(sp)
    800030b4:	02010413          	addi	s0,sp,32
        return running;
    800030b8:	00009797          	auipc	a5,0x9
    800030bc:	aa87b783          	ld	a5,-1368(a5) # 8000bb60 <_GLOBAL_OFFSET_TABLE_+0x40>
    800030c0:	0007b483          	ld	s1,0(a5)
        if (!running) return -1;
    800030c4:	04048263          	beqz	s1,80003108 <_ZN10KSemaphore6wait_nEj+0x8c>
        waitError = value;
    800030c8:	060489a3          	sb	zero,115(s1)
        if (block(n) < 0) return -1;
    800030cc:	00000097          	auipc	ra,0x0
    800030d0:	df8080e7          	jalr	-520(ra) # 80002ec4 <_ZN10KSemaphore5blockEj>
    800030d4:	02054e63          	bltz	a0,80003110 <_ZN10KSemaphore6wait_nEj+0x94>
        return waitError;
    800030d8:	0734c783          	lbu	a5,115(s1)
        if (running->getWaitError()) return -1;
    800030dc:	02079e63          	bnez	a5,80003118 <_ZN10KSemaphore6wait_nEj+0x9c>
    return 0;
    800030e0:	00000513          	li	a0,0

}
    800030e4:	01813083          	ld	ra,24(sp)
    800030e8:	01013403          	ld	s0,16(sp)
    800030ec:	00813483          	ld	s1,8(sp)
    800030f0:	02010113          	addi	sp,sp,32
    800030f4:	00008067          	ret
    if (closed) return -1;
    800030f8:	fff00513          	li	a0,-1
    800030fc:	00008067          	ret
    if (n == 0) return -1;
    80003100:	fff00513          	li	a0,-1
}
    80003104:	00008067          	ret
        if (!running) return -1;
    80003108:	fff00513          	li	a0,-1
    8000310c:	fd9ff06f          	j	800030e4 <_ZN10KSemaphore6wait_nEj+0x68>
        if (block(n) < 0) return -1;
    80003110:	fff00513          	li	a0,-1
    80003114:	fd1ff06f          	j	800030e4 <_ZN10KSemaphore6wait_nEj+0x68>
        if (running->getWaitError()) return -1;
    80003118:	fff00513          	li	a0,-1
    8000311c:	fc9ff06f          	j	800030e4 <_ZN10KSemaphore6wait_nEj+0x68>

0000000080003120 <_ZN10KSemaphore4waitEv>:
{
    80003120:	ff010113          	addi	sp,sp,-16
    80003124:	00113423          	sd	ra,8(sp)
    80003128:	00813023          	sd	s0,0(sp)
    8000312c:	01010413          	addi	s0,sp,16
    return wait_n(1);
    80003130:	00100593          	li	a1,1
    80003134:	00000097          	auipc	ra,0x0
    80003138:	f48080e7          	jalr	-184(ra) # 8000307c <_ZN10KSemaphore6wait_nEj>
}
    8000313c:	00813083          	ld	ra,8(sp)
    80003140:	00013403          	ld	s0,0(sp)
    80003144:	01010113          	addi	sp,sp,16
    80003148:	00008067          	ret

000000008000314c <_ZN10KSemaphore8signal_nEj>:

int KSemaphore::signal_n(unsigned n)
{
    if (closed) return -1;
    8000314c:	00454783          	lbu	a5,4(a0)
    80003150:	06079063          	bnez	a5,800031b0 <_ZN10KSemaphore8signal_nEj+0x64>
{
    80003154:	fe010113          	addi	sp,sp,-32
    80003158:	00113c23          	sd	ra,24(sp)
    8000315c:	00813823          	sd	s0,16(sp)
    80003160:	00913423          	sd	s1,8(sp)
    80003164:	02010413          	addi	s0,sp,32
    80003168:	00050493          	mv	s1,a0
    if (n == 0) return -1;
    8000316c:	04058663          	beqz	a1,800031b8 <_ZN10KSemaphore8signal_nEj+0x6c>

    value += (int)n;
    80003170:	00052783          	lw	a5,0(a0)
    80003174:	00b785bb          	addw	a1,a5,a1
    80003178:	00b52023          	sw	a1,0(a0)

    while (head && value >= (int)head->requested)
    8000317c:	0084b703          	ld	a4,8(s1)
    80003180:	04070063          	beqz	a4,800031c0 <_ZN10KSemaphore8signal_nEj+0x74>
    80003184:	0004a783          	lw	a5,0(s1)
    80003188:	00872703          	lw	a4,8(a4)
    8000318c:	04e7c663          	blt	a5,a4,800031d8 <_ZN10KSemaphore8signal_nEj+0x8c>
    {
        value -= (int)head->requested;
    80003190:	40e787bb          	subw	a5,a5,a4
    80003194:	00f4a023          	sw	a5,0(s1)

        if (unblock() == nullptr) return -1;
    80003198:	00048513          	mv	a0,s1
    8000319c:	00000097          	auipc	ra,0x0
    800031a0:	de0080e7          	jalr	-544(ra) # 80002f7c <_ZN10KSemaphore7unblockEv>
    800031a4:	fc051ce3          	bnez	a0,8000317c <_ZN10KSemaphore8signal_nEj+0x30>
    800031a8:	fff00513          	li	a0,-1
    800031ac:	0180006f          	j	800031c4 <_ZN10KSemaphore8signal_nEj+0x78>
    if (closed) return -1;
    800031b0:	fff00513          	li	a0,-1
    }

    return 0;
}
    800031b4:	00008067          	ret
    if (n == 0) return -1;
    800031b8:	fff00513          	li	a0,-1
    800031bc:	0080006f          	j	800031c4 <_ZN10KSemaphore8signal_nEj+0x78>
    return 0;
    800031c0:	00000513          	li	a0,0
}
    800031c4:	01813083          	ld	ra,24(sp)
    800031c8:	01013403          	ld	s0,16(sp)
    800031cc:	00813483          	ld	s1,8(sp)
    800031d0:	02010113          	addi	sp,sp,32
    800031d4:	00008067          	ret
    return 0;
    800031d8:	00000513          	li	a0,0
    800031dc:	fe9ff06f          	j	800031c4 <_ZN10KSemaphore8signal_nEj+0x78>

00000000800031e0 <_ZN10KSemaphore6signalEv>:
{
    800031e0:	ff010113          	addi	sp,sp,-16
    800031e4:	00113423          	sd	ra,8(sp)
    800031e8:	00813023          	sd	s0,0(sp)
    800031ec:	01010413          	addi	s0,sp,16
    return signal_n(1);
    800031f0:	00100593          	li	a1,1
    800031f4:	00000097          	auipc	ra,0x0
    800031f8:	f58080e7          	jalr	-168(ra) # 8000314c <_ZN10KSemaphore8signal_nEj>
}
    800031fc:	00813083          	ld	ra,8(sp)
    80003200:	00013403          	ld	s0,0(sp)
    80003204:	01010113          	addi	sp,sp,16
    80003208:	00008067          	ret

000000008000320c <_ZL16producerKeyboardPv>:
    sem_t wait;
};

static volatile int threadEnd = 0;

static void producerKeyboard(void *arg) {
    8000320c:	fe010113          	addi	sp,sp,-32
    80003210:	00113c23          	sd	ra,24(sp)
    80003214:	00813823          	sd	s0,16(sp)
    80003218:	00913423          	sd	s1,8(sp)
    8000321c:	01213023          	sd	s2,0(sp)
    80003220:	02010413          	addi	s0,sp,32
    80003224:	00050493          	mv	s1,a0
    struct thread_data *data = (struct thread_data *) arg;

    int key;
    int i = 0;
    80003228:	00000913          	li	s2,0
    8000322c:	00c0006f          	j	80003238 <_ZL16producerKeyboardPv+0x2c>
    while ((key = getc()) != 0x1b) {
        data->buffer->put(key);
        i++;

        if (i % (10 * data->id) == 0) {
            thread_dispatch();
    80003230:	ffffe097          	auipc	ra,0xffffe
    80003234:	4f4080e7          	jalr	1268(ra) # 80001724 <_Z15thread_dispatchv>
    while ((key = getc()) != 0x1b) {
    80003238:	ffffe097          	auipc	ra,0xffffe
    8000323c:	700080e7          	jalr	1792(ra) # 80001938 <_Z4getcv>
    80003240:	0005059b          	sext.w	a1,a0
    80003244:	01b00793          	li	a5,27
    80003248:	02f58a63          	beq	a1,a5,8000327c <_ZL16producerKeyboardPv+0x70>
        data->buffer->put(key);
    8000324c:	0084b503          	ld	a0,8(s1)
    80003250:	00003097          	auipc	ra,0x3
    80003254:	400080e7          	jalr	1024(ra) # 80006650 <_ZN6Buffer3putEi>
        i++;
    80003258:	0019071b          	addiw	a4,s2,1
    8000325c:	0007091b          	sext.w	s2,a4
        if (i % (10 * data->id) == 0) {
    80003260:	0004a683          	lw	a3,0(s1)
    80003264:	0026979b          	slliw	a5,a3,0x2
    80003268:	00d787bb          	addw	a5,a5,a3
    8000326c:	0017979b          	slliw	a5,a5,0x1
    80003270:	02f767bb          	remw	a5,a4,a5
    80003274:	fc0792e3          	bnez	a5,80003238 <_ZL16producerKeyboardPv+0x2c>
    80003278:	fb9ff06f          	j	80003230 <_ZL16producerKeyboardPv+0x24>
        }
    }

    threadEnd = 1;
    8000327c:	00100793          	li	a5,1
    80003280:	00009717          	auipc	a4,0x9
    80003284:	bef72823          	sw	a5,-1040(a4) # 8000be70 <_ZL9threadEnd>
    data->buffer->put('!');
    80003288:	02100593          	li	a1,33
    8000328c:	0084b503          	ld	a0,8(s1)
    80003290:	00003097          	auipc	ra,0x3
    80003294:	3c0080e7          	jalr	960(ra) # 80006650 <_ZN6Buffer3putEi>

    sem_signal(data->wait);
    80003298:	0104b503          	ld	a0,16(s1)
    8000329c:	ffffe097          	auipc	ra,0xffffe
    800032a0:	57c080e7          	jalr	1404(ra) # 80001818 <_Z10sem_signalP4_sem>
}
    800032a4:	01813083          	ld	ra,24(sp)
    800032a8:	01013403          	ld	s0,16(sp)
    800032ac:	00813483          	ld	s1,8(sp)
    800032b0:	00013903          	ld	s2,0(sp)
    800032b4:	02010113          	addi	sp,sp,32
    800032b8:	00008067          	ret

00000000800032bc <_ZL8producerPv>:

static void producer(void *arg) {
    800032bc:	fe010113          	addi	sp,sp,-32
    800032c0:	00113c23          	sd	ra,24(sp)
    800032c4:	00813823          	sd	s0,16(sp)
    800032c8:	00913423          	sd	s1,8(sp)
    800032cc:	01213023          	sd	s2,0(sp)
    800032d0:	02010413          	addi	s0,sp,32
    800032d4:	00050493          	mv	s1,a0
    struct thread_data *data = (struct thread_data *) arg;

    int i = 0;
    800032d8:	00000913          	li	s2,0
    800032dc:	00c0006f          	j	800032e8 <_ZL8producerPv+0x2c>
    while (!threadEnd) {
        data->buffer->put(data->id + '0');
        i++;

        if (i % (10 * data->id) == 0) {
            thread_dispatch();
    800032e0:	ffffe097          	auipc	ra,0xffffe
    800032e4:	444080e7          	jalr	1092(ra) # 80001724 <_Z15thread_dispatchv>
    while (!threadEnd) {
    800032e8:	00009797          	auipc	a5,0x9
    800032ec:	b887a783          	lw	a5,-1144(a5) # 8000be70 <_ZL9threadEnd>
    800032f0:	02079e63          	bnez	a5,8000332c <_ZL8producerPv+0x70>
        data->buffer->put(data->id + '0');
    800032f4:	0004a583          	lw	a1,0(s1)
    800032f8:	0305859b          	addiw	a1,a1,48
    800032fc:	0084b503          	ld	a0,8(s1)
    80003300:	00003097          	auipc	ra,0x3
    80003304:	350080e7          	jalr	848(ra) # 80006650 <_ZN6Buffer3putEi>
        i++;
    80003308:	0019071b          	addiw	a4,s2,1
    8000330c:	0007091b          	sext.w	s2,a4
        if (i % (10 * data->id) == 0) {
    80003310:	0004a683          	lw	a3,0(s1)
    80003314:	0026979b          	slliw	a5,a3,0x2
    80003318:	00d787bb          	addw	a5,a5,a3
    8000331c:	0017979b          	slliw	a5,a5,0x1
    80003320:	02f767bb          	remw	a5,a4,a5
    80003324:	fc0792e3          	bnez	a5,800032e8 <_ZL8producerPv+0x2c>
    80003328:	fb9ff06f          	j	800032e0 <_ZL8producerPv+0x24>
        }
    }

    sem_signal(data->wait);
    8000332c:	0104b503          	ld	a0,16(s1)
    80003330:	ffffe097          	auipc	ra,0xffffe
    80003334:	4e8080e7          	jalr	1256(ra) # 80001818 <_Z10sem_signalP4_sem>
}
    80003338:	01813083          	ld	ra,24(sp)
    8000333c:	01013403          	ld	s0,16(sp)
    80003340:	00813483          	ld	s1,8(sp)
    80003344:	00013903          	ld	s2,0(sp)
    80003348:	02010113          	addi	sp,sp,32
    8000334c:	00008067          	ret

0000000080003350 <_ZL8consumerPv>:

static void consumer(void *arg) {
    80003350:	fd010113          	addi	sp,sp,-48
    80003354:	02113423          	sd	ra,40(sp)
    80003358:	02813023          	sd	s0,32(sp)
    8000335c:	00913c23          	sd	s1,24(sp)
    80003360:	01213823          	sd	s2,16(sp)
    80003364:	01313423          	sd	s3,8(sp)
    80003368:	03010413          	addi	s0,sp,48
    8000336c:	00050913          	mv	s2,a0
    struct thread_data *data = (struct thread_data *) arg;

    int i = 0;
    80003370:	00000993          	li	s3,0
    80003374:	01c0006f          	j	80003390 <_ZL8consumerPv+0x40>
        i++;

        putc(key);

        if (i % (5 * data->id) == 0) {
            thread_dispatch();
    80003378:	ffffe097          	auipc	ra,0xffffe
    8000337c:	3ac080e7          	jalr	940(ra) # 80001724 <_Z15thread_dispatchv>
    80003380:	0500006f          	j	800033d0 <_ZL8consumerPv+0x80>
        }

        if (i % 80 == 0) {
            putc('\n');
    80003384:	00a00513          	li	a0,10
    80003388:	ffffe097          	auipc	ra,0xffffe
    8000338c:	58c080e7          	jalr	1420(ra) # 80001914 <_Z4putcc>
    while (!threadEnd) {
    80003390:	00009797          	auipc	a5,0x9
    80003394:	ae07a783          	lw	a5,-1312(a5) # 8000be70 <_ZL9threadEnd>
    80003398:	06079063          	bnez	a5,800033f8 <_ZL8consumerPv+0xa8>
        int key = data->buffer->get();
    8000339c:	00893503          	ld	a0,8(s2)
    800033a0:	00003097          	auipc	ra,0x3
    800033a4:	340080e7          	jalr	832(ra) # 800066e0 <_ZN6Buffer3getEv>
        i++;
    800033a8:	0019849b          	addiw	s1,s3,1
    800033ac:	0004899b          	sext.w	s3,s1
        putc(key);
    800033b0:	0ff57513          	andi	a0,a0,255
    800033b4:	ffffe097          	auipc	ra,0xffffe
    800033b8:	560080e7          	jalr	1376(ra) # 80001914 <_Z4putcc>
        if (i % (5 * data->id) == 0) {
    800033bc:	00092703          	lw	a4,0(s2)
    800033c0:	0027179b          	slliw	a5,a4,0x2
    800033c4:	00e787bb          	addw	a5,a5,a4
    800033c8:	02f4e7bb          	remw	a5,s1,a5
    800033cc:	fa0786e3          	beqz	a5,80003378 <_ZL8consumerPv+0x28>
        if (i % 80 == 0) {
    800033d0:	05000793          	li	a5,80
    800033d4:	02f4e4bb          	remw	s1,s1,a5
    800033d8:	fa049ce3          	bnez	s1,80003390 <_ZL8consumerPv+0x40>
    800033dc:	fa9ff06f          	j	80003384 <_ZL8consumerPv+0x34>
        }
    }

    while (data->buffer->getCnt() > 0) {
        int key = data->buffer->get();
    800033e0:	00893503          	ld	a0,8(s2)
    800033e4:	00003097          	auipc	ra,0x3
    800033e8:	2fc080e7          	jalr	764(ra) # 800066e0 <_ZN6Buffer3getEv>
        putc(key);
    800033ec:	0ff57513          	andi	a0,a0,255
    800033f0:	ffffe097          	auipc	ra,0xffffe
    800033f4:	524080e7          	jalr	1316(ra) # 80001914 <_Z4putcc>
    while (data->buffer->getCnt() > 0) {
    800033f8:	00893503          	ld	a0,8(s2)
    800033fc:	00003097          	auipc	ra,0x3
    80003400:	370080e7          	jalr	880(ra) # 8000676c <_ZN6Buffer6getCntEv>
    80003404:	fca04ee3          	bgtz	a0,800033e0 <_ZL8consumerPv+0x90>
    }

    sem_signal(data->wait);
    80003408:	01093503          	ld	a0,16(s2)
    8000340c:	ffffe097          	auipc	ra,0xffffe
    80003410:	40c080e7          	jalr	1036(ra) # 80001818 <_Z10sem_signalP4_sem>
}
    80003414:	02813083          	ld	ra,40(sp)
    80003418:	02013403          	ld	s0,32(sp)
    8000341c:	01813483          	ld	s1,24(sp)
    80003420:	01013903          	ld	s2,16(sp)
    80003424:	00813983          	ld	s3,8(sp)
    80003428:	03010113          	addi	sp,sp,48
    8000342c:	00008067          	ret

0000000080003430 <_Z22producerConsumer_C_APIv>:

void producerConsumer_C_API() {
    80003430:	f9010113          	addi	sp,sp,-112
    80003434:	06113423          	sd	ra,104(sp)
    80003438:	06813023          	sd	s0,96(sp)
    8000343c:	04913c23          	sd	s1,88(sp)
    80003440:	05213823          	sd	s2,80(sp)
    80003444:	05313423          	sd	s3,72(sp)
    80003448:	05413023          	sd	s4,64(sp)
    8000344c:	03513c23          	sd	s5,56(sp)
    80003450:	03613823          	sd	s6,48(sp)
    80003454:	07010413          	addi	s0,sp,112
        sem_wait(waitForAll);
    }

    sem_close(waitForAll);

    delete buffer;
    80003458:	00010b13          	mv	s6,sp
    printString("Unesite broj proizvodjaca?\n");
    8000345c:	00006517          	auipc	a0,0x6
    80003460:	cd450513          	addi	a0,a0,-812 # 80009130 <CONSOLE_STATUS+0x120>
    80003464:	00002097          	auipc	ra,0x2
    80003468:	220080e7          	jalr	544(ra) # 80005684 <_Z11printStringPKc>
    getString(input, 30);
    8000346c:	01e00593          	li	a1,30
    80003470:	fa040493          	addi	s1,s0,-96
    80003474:	00048513          	mv	a0,s1
    80003478:	00002097          	auipc	ra,0x2
    8000347c:	294080e7          	jalr	660(ra) # 8000570c <_Z9getStringPci>
    threadNum = stringToInt(input);
    80003480:	00048513          	mv	a0,s1
    80003484:	00002097          	auipc	ra,0x2
    80003488:	360080e7          	jalr	864(ra) # 800057e4 <_Z11stringToIntPKc>
    8000348c:	00050913          	mv	s2,a0
    printString("Unesite velicinu bafera?\n");
    80003490:	00006517          	auipc	a0,0x6
    80003494:	cc050513          	addi	a0,a0,-832 # 80009150 <CONSOLE_STATUS+0x140>
    80003498:	00002097          	auipc	ra,0x2
    8000349c:	1ec080e7          	jalr	492(ra) # 80005684 <_Z11printStringPKc>
    getString(input, 30);
    800034a0:	01e00593          	li	a1,30
    800034a4:	00048513          	mv	a0,s1
    800034a8:	00002097          	auipc	ra,0x2
    800034ac:	264080e7          	jalr	612(ra) # 8000570c <_Z9getStringPci>
    n = stringToInt(input);
    800034b0:	00048513          	mv	a0,s1
    800034b4:	00002097          	auipc	ra,0x2
    800034b8:	330080e7          	jalr	816(ra) # 800057e4 <_Z11stringToIntPKc>
    800034bc:	00050493          	mv	s1,a0
    printString("Broj proizvodjaca "); printInt(threadNum);
    800034c0:	00006517          	auipc	a0,0x6
    800034c4:	cb050513          	addi	a0,a0,-848 # 80009170 <CONSOLE_STATUS+0x160>
    800034c8:	00002097          	auipc	ra,0x2
    800034cc:	1bc080e7          	jalr	444(ra) # 80005684 <_Z11printStringPKc>
    800034d0:	00000613          	li	a2,0
    800034d4:	00a00593          	li	a1,10
    800034d8:	00090513          	mv	a0,s2
    800034dc:	00002097          	auipc	ra,0x2
    800034e0:	358080e7          	jalr	856(ra) # 80005834 <_Z8printIntiii>
    printString(" i velicina bafera "); printInt(n);
    800034e4:	00006517          	auipc	a0,0x6
    800034e8:	ca450513          	addi	a0,a0,-860 # 80009188 <CONSOLE_STATUS+0x178>
    800034ec:	00002097          	auipc	ra,0x2
    800034f0:	198080e7          	jalr	408(ra) # 80005684 <_Z11printStringPKc>
    800034f4:	00000613          	li	a2,0
    800034f8:	00a00593          	li	a1,10
    800034fc:	00048513          	mv	a0,s1
    80003500:	00002097          	auipc	ra,0x2
    80003504:	334080e7          	jalr	820(ra) # 80005834 <_Z8printIntiii>
    printString(".\n");
    80003508:	00006517          	auipc	a0,0x6
    8000350c:	c9850513          	addi	a0,a0,-872 # 800091a0 <CONSOLE_STATUS+0x190>
    80003510:	00002097          	auipc	ra,0x2
    80003514:	174080e7          	jalr	372(ra) # 80005684 <_Z11printStringPKc>
    if(threadNum > n) {
    80003518:	0324c463          	blt	s1,s2,80003540 <_Z22producerConsumer_C_APIv+0x110>
    } else if (threadNum < 1) {
    8000351c:	03205c63          	blez	s2,80003554 <_Z22producerConsumer_C_APIv+0x124>
    Buffer *buffer = new Buffer(n);
    80003520:	03800513          	li	a0,56
    80003524:	fffff097          	auipc	ra,0xfffff
    80003528:	be4080e7          	jalr	-1052(ra) # 80002108 <_Znwm>
    8000352c:	00050a13          	mv	s4,a0
    80003530:	00048593          	mv	a1,s1
    80003534:	00003097          	auipc	ra,0x3
    80003538:	080080e7          	jalr	128(ra) # 800065b4 <_ZN6BufferC1Ei>
    8000353c:	0300006f          	j	8000356c <_Z22producerConsumer_C_APIv+0x13c>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    80003540:	00006517          	auipc	a0,0x6
    80003544:	c6850513          	addi	a0,a0,-920 # 800091a8 <CONSOLE_STATUS+0x198>
    80003548:	00002097          	auipc	ra,0x2
    8000354c:	13c080e7          	jalr	316(ra) # 80005684 <_Z11printStringPKc>
        return;
    80003550:	0140006f          	j	80003564 <_Z22producerConsumer_C_APIv+0x134>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    80003554:	00006517          	auipc	a0,0x6
    80003558:	c9450513          	addi	a0,a0,-876 # 800091e8 <CONSOLE_STATUS+0x1d8>
    8000355c:	00002097          	auipc	ra,0x2
    80003560:	128080e7          	jalr	296(ra) # 80005684 <_Z11printStringPKc>
        return;
    80003564:	000b0113          	mv	sp,s6
    80003568:	1500006f          	j	800036b8 <_Z22producerConsumer_C_APIv+0x288>
    sem_open(&waitForAll, 0);
    8000356c:	00000593          	li	a1,0
    80003570:	00009517          	auipc	a0,0x9
    80003574:	90850513          	addi	a0,a0,-1784 # 8000be78 <_ZL10waitForAll>
    80003578:	ffffe097          	auipc	ra,0xffffe
    8000357c:	1f0080e7          	jalr	496(ra) # 80001768 <_Z8sem_openPP4_semj>
    thread_t threads[threadNum];
    80003580:	00391793          	slli	a5,s2,0x3
    80003584:	00f78793          	addi	a5,a5,15
    80003588:	ff07f793          	andi	a5,a5,-16
    8000358c:	40f10133          	sub	sp,sp,a5
    80003590:	00010a93          	mv	s5,sp
    struct thread_data data[threadNum + 1];
    80003594:	0019071b          	addiw	a4,s2,1
    80003598:	00171793          	slli	a5,a4,0x1
    8000359c:	00e787b3          	add	a5,a5,a4
    800035a0:	00379793          	slli	a5,a5,0x3
    800035a4:	00f78793          	addi	a5,a5,15
    800035a8:	ff07f793          	andi	a5,a5,-16
    800035ac:	40f10133          	sub	sp,sp,a5
    800035b0:	00010993          	mv	s3,sp
    data[threadNum].id = threadNum;
    800035b4:	00191613          	slli	a2,s2,0x1
    800035b8:	012607b3          	add	a5,a2,s2
    800035bc:	00379793          	slli	a5,a5,0x3
    800035c0:	00f987b3          	add	a5,s3,a5
    800035c4:	0127a023          	sw	s2,0(a5)
    data[threadNum].buffer = buffer;
    800035c8:	0147b423          	sd	s4,8(a5)
    data[threadNum].wait = waitForAll;
    800035cc:	00009717          	auipc	a4,0x9
    800035d0:	8ac73703          	ld	a4,-1876(a4) # 8000be78 <_ZL10waitForAll>
    800035d4:	00e7b823          	sd	a4,16(a5)
    thread_create(&consumerThread, consumer, data + threadNum);
    800035d8:	00078613          	mv	a2,a5
    800035dc:	00000597          	auipc	a1,0x0
    800035e0:	d7458593          	addi	a1,a1,-652 # 80003350 <_ZL8consumerPv>
    800035e4:	f9840513          	addi	a0,s0,-104
    800035e8:	ffffe097          	auipc	ra,0xffffe
    800035ec:	084080e7          	jalr	132(ra) # 8000166c <_Z13thread_createPP7_threadPFvPvES2_>
    for (int i = 0; i < threadNum; i++) {
    800035f0:	00000493          	li	s1,0
    800035f4:	0280006f          	j	8000361c <_Z22producerConsumer_C_APIv+0x1ec>
        thread_create(threads + i,
    800035f8:	00000597          	auipc	a1,0x0
    800035fc:	c1458593          	addi	a1,a1,-1004 # 8000320c <_ZL16producerKeyboardPv>
                      data + i);
    80003600:	00179613          	slli	a2,a5,0x1
    80003604:	00f60633          	add	a2,a2,a5
    80003608:	00361613          	slli	a2,a2,0x3
        thread_create(threads + i,
    8000360c:	00c98633          	add	a2,s3,a2
    80003610:	ffffe097          	auipc	ra,0xffffe
    80003614:	05c080e7          	jalr	92(ra) # 8000166c <_Z13thread_createPP7_threadPFvPvES2_>
    for (int i = 0; i < threadNum; i++) {
    80003618:	0014849b          	addiw	s1,s1,1
    8000361c:	0524d263          	bge	s1,s2,80003660 <_Z22producerConsumer_C_APIv+0x230>
        data[i].id = i;
    80003620:	00149793          	slli	a5,s1,0x1
    80003624:	009787b3          	add	a5,a5,s1
    80003628:	00379793          	slli	a5,a5,0x3
    8000362c:	00f987b3          	add	a5,s3,a5
    80003630:	0097a023          	sw	s1,0(a5)
        data[i].buffer = buffer;
    80003634:	0147b423          	sd	s4,8(a5)
        data[i].wait = waitForAll;
    80003638:	00009717          	auipc	a4,0x9
    8000363c:	84073703          	ld	a4,-1984(a4) # 8000be78 <_ZL10waitForAll>
    80003640:	00e7b823          	sd	a4,16(a5)
        thread_create(threads + i,
    80003644:	00048793          	mv	a5,s1
    80003648:	00349513          	slli	a0,s1,0x3
    8000364c:	00aa8533          	add	a0,s5,a0
    80003650:	fa9054e3          	blez	s1,800035f8 <_Z22producerConsumer_C_APIv+0x1c8>
    80003654:	00000597          	auipc	a1,0x0
    80003658:	c6858593          	addi	a1,a1,-920 # 800032bc <_ZL8producerPv>
    8000365c:	fa5ff06f          	j	80003600 <_Z22producerConsumer_C_APIv+0x1d0>
    thread_dispatch();
    80003660:	ffffe097          	auipc	ra,0xffffe
    80003664:	0c4080e7          	jalr	196(ra) # 80001724 <_Z15thread_dispatchv>
    for (int i = 0; i <= threadNum; i++) {
    80003668:	00000493          	li	s1,0
    8000366c:	00994e63          	blt	s2,s1,80003688 <_Z22producerConsumer_C_APIv+0x258>
        sem_wait(waitForAll);
    80003670:	00009517          	auipc	a0,0x9
    80003674:	80853503          	ld	a0,-2040(a0) # 8000be78 <_ZL10waitForAll>
    80003678:	ffffe097          	auipc	ra,0xffffe
    8000367c:	16c080e7          	jalr	364(ra) # 800017e4 <_Z8sem_waitP4_sem>
    for (int i = 0; i <= threadNum; i++) {
    80003680:	0014849b          	addiw	s1,s1,1
    80003684:	fe9ff06f          	j	8000366c <_Z22producerConsumer_C_APIv+0x23c>
    sem_close(waitForAll);
    80003688:	00008517          	auipc	a0,0x8
    8000368c:	7f053503          	ld	a0,2032(a0) # 8000be78 <_ZL10waitForAll>
    80003690:	ffffe097          	auipc	ra,0xffffe
    80003694:	120080e7          	jalr	288(ra) # 800017b0 <_Z9sem_closeP4_sem>
    delete buffer;
    80003698:	000a0e63          	beqz	s4,800036b4 <_Z22producerConsumer_C_APIv+0x284>
    8000369c:	000a0513          	mv	a0,s4
    800036a0:	00003097          	auipc	ra,0x3
    800036a4:	154080e7          	jalr	340(ra) # 800067f4 <_ZN6BufferD1Ev>
    800036a8:	000a0513          	mv	a0,s4
    800036ac:	fffff097          	auipc	ra,0xfffff
    800036b0:	a84080e7          	jalr	-1404(ra) # 80002130 <_ZdlPv>
    800036b4:	000b0113          	mv	sp,s6

}
    800036b8:	f9040113          	addi	sp,s0,-112
    800036bc:	06813083          	ld	ra,104(sp)
    800036c0:	06013403          	ld	s0,96(sp)
    800036c4:	05813483          	ld	s1,88(sp)
    800036c8:	05013903          	ld	s2,80(sp)
    800036cc:	04813983          	ld	s3,72(sp)
    800036d0:	04013a03          	ld	s4,64(sp)
    800036d4:	03813a83          	ld	s5,56(sp)
    800036d8:	03013b03          	ld	s6,48(sp)
    800036dc:	07010113          	addi	sp,sp,112
    800036e0:	00008067          	ret
    800036e4:	00050493          	mv	s1,a0
    Buffer *buffer = new Buffer(n);
    800036e8:	000a0513          	mv	a0,s4
    800036ec:	fffff097          	auipc	ra,0xfffff
    800036f0:	a44080e7          	jalr	-1468(ra) # 80002130 <_ZdlPv>
    800036f4:	00048513          	mv	a0,s1
    800036f8:	0000a097          	auipc	ra,0xa
    800036fc:	890080e7          	jalr	-1904(ra) # 8000cf88 <_Unwind_Resume>

0000000080003700 <_ZL9fibonaccim>:
static volatile bool finishedA = false;
static volatile bool finishedB = false;
static volatile bool finishedC = false;
static volatile bool finishedD = false;

static uint64 fibonacci(uint64 n) {
    80003700:	fe010113          	addi	sp,sp,-32
    80003704:	00113c23          	sd	ra,24(sp)
    80003708:	00813823          	sd	s0,16(sp)
    8000370c:	00913423          	sd	s1,8(sp)
    80003710:	01213023          	sd	s2,0(sp)
    80003714:	02010413          	addi	s0,sp,32
    80003718:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    8000371c:	00100793          	li	a5,1
    80003720:	02a7f863          	bgeu	a5,a0,80003750 <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { thread_dispatch(); }
    80003724:	00a00793          	li	a5,10
    80003728:	02f577b3          	remu	a5,a0,a5
    8000372c:	02078e63          	beqz	a5,80003768 <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    80003730:	fff48513          	addi	a0,s1,-1
    80003734:	00000097          	auipc	ra,0x0
    80003738:	fcc080e7          	jalr	-52(ra) # 80003700 <_ZL9fibonaccim>
    8000373c:	00050913          	mv	s2,a0
    80003740:	ffe48513          	addi	a0,s1,-2
    80003744:	00000097          	auipc	ra,0x0
    80003748:	fbc080e7          	jalr	-68(ra) # 80003700 <_ZL9fibonaccim>
    8000374c:	00a90533          	add	a0,s2,a0
}
    80003750:	01813083          	ld	ra,24(sp)
    80003754:	01013403          	ld	s0,16(sp)
    80003758:	00813483          	ld	s1,8(sp)
    8000375c:	00013903          	ld	s2,0(sp)
    80003760:	02010113          	addi	sp,sp,32
    80003764:	00008067          	ret
    if (n % 10 == 0) { thread_dispatch(); }
    80003768:	ffffe097          	auipc	ra,0xffffe
    8000376c:	fbc080e7          	jalr	-68(ra) # 80001724 <_Z15thread_dispatchv>
    80003770:	fc1ff06f          	j	80003730 <_ZL9fibonaccim+0x30>

0000000080003774 <_ZN7WorkerA11workerBodyAEPv>:
    void run() override {
        workerBodyD(nullptr);
    }
};

void WorkerA::workerBodyA(void *arg) {
    80003774:	fe010113          	addi	sp,sp,-32
    80003778:	00113c23          	sd	ra,24(sp)
    8000377c:	00813823          	sd	s0,16(sp)
    80003780:	00913423          	sd	s1,8(sp)
    80003784:	01213023          	sd	s2,0(sp)
    80003788:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++) {
    8000378c:	00000913          	li	s2,0
    80003790:	0380006f          	j	800037c8 <_ZN7WorkerA11workerBodyAEPv+0x54>
        printString("A: i="); printInt(i); printString("\n");
        for (uint64 j = 0; j < 10000; j++) {
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
            thread_dispatch();
    80003794:	ffffe097          	auipc	ra,0xffffe
    80003798:	f90080e7          	jalr	-112(ra) # 80001724 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    8000379c:	00148493          	addi	s1,s1,1
    800037a0:	000027b7          	lui	a5,0x2
    800037a4:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    800037a8:	0097ee63          	bltu	a5,s1,800037c4 <_ZN7WorkerA11workerBodyAEPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    800037ac:	00000713          	li	a4,0
    800037b0:	000077b7          	lui	a5,0x7
    800037b4:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    800037b8:	fce7eee3          	bltu	a5,a4,80003794 <_ZN7WorkerA11workerBodyAEPv+0x20>
    800037bc:	00170713          	addi	a4,a4,1
    800037c0:	ff1ff06f          	j	800037b0 <_ZN7WorkerA11workerBodyAEPv+0x3c>
    for (uint64 i = 0; i < 10; i++) {
    800037c4:	00190913          	addi	s2,s2,1
    800037c8:	00900793          	li	a5,9
    800037cc:	0527e063          	bltu	a5,s2,8000380c <_ZN7WorkerA11workerBodyAEPv+0x98>
        printString("A: i="); printInt(i); printString("\n");
    800037d0:	00006517          	auipc	a0,0x6
    800037d4:	a4850513          	addi	a0,a0,-1464 # 80009218 <CONSOLE_STATUS+0x208>
    800037d8:	00002097          	auipc	ra,0x2
    800037dc:	eac080e7          	jalr	-340(ra) # 80005684 <_Z11printStringPKc>
    800037e0:	00000613          	li	a2,0
    800037e4:	00a00593          	li	a1,10
    800037e8:	0009051b          	sext.w	a0,s2
    800037ec:	00002097          	auipc	ra,0x2
    800037f0:	048080e7          	jalr	72(ra) # 80005834 <_Z8printIntiii>
    800037f4:	00006517          	auipc	a0,0x6
    800037f8:	c7450513          	addi	a0,a0,-908 # 80009468 <CONSOLE_STATUS+0x458>
    800037fc:	00002097          	auipc	ra,0x2
    80003800:	e88080e7          	jalr	-376(ra) # 80005684 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80003804:	00000493          	li	s1,0
    80003808:	f99ff06f          	j	800037a0 <_ZN7WorkerA11workerBodyAEPv+0x2c>
        }
    }
    printString("A finished!\n");
    8000380c:	00006517          	auipc	a0,0x6
    80003810:	a1450513          	addi	a0,a0,-1516 # 80009220 <CONSOLE_STATUS+0x210>
    80003814:	00002097          	auipc	ra,0x2
    80003818:	e70080e7          	jalr	-400(ra) # 80005684 <_Z11printStringPKc>
    finishedA = true;
    8000381c:	00100793          	li	a5,1
    80003820:	00008717          	auipc	a4,0x8
    80003824:	66f70023          	sb	a5,1632(a4) # 8000be80 <_ZL9finishedA>
}
    80003828:	01813083          	ld	ra,24(sp)
    8000382c:	01013403          	ld	s0,16(sp)
    80003830:	00813483          	ld	s1,8(sp)
    80003834:	00013903          	ld	s2,0(sp)
    80003838:	02010113          	addi	sp,sp,32
    8000383c:	00008067          	ret

0000000080003840 <_ZN7WorkerB11workerBodyBEPv>:

void WorkerB::workerBodyB(void *arg) {
    80003840:	fe010113          	addi	sp,sp,-32
    80003844:	00113c23          	sd	ra,24(sp)
    80003848:	00813823          	sd	s0,16(sp)
    8000384c:	00913423          	sd	s1,8(sp)
    80003850:	01213023          	sd	s2,0(sp)
    80003854:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++) {
    80003858:	00000913          	li	s2,0
    8000385c:	0380006f          	j	80003894 <_ZN7WorkerB11workerBodyBEPv+0x54>
        printString("B: i="); printInt(i); printString("\n");
        for (uint64 j = 0; j < 10000; j++) {
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
            thread_dispatch();
    80003860:	ffffe097          	auipc	ra,0xffffe
    80003864:	ec4080e7          	jalr	-316(ra) # 80001724 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    80003868:	00148493          	addi	s1,s1,1
    8000386c:	000027b7          	lui	a5,0x2
    80003870:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80003874:	0097ee63          	bltu	a5,s1,80003890 <_ZN7WorkerB11workerBodyBEPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80003878:	00000713          	li	a4,0
    8000387c:	000077b7          	lui	a5,0x7
    80003880:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80003884:	fce7eee3          	bltu	a5,a4,80003860 <_ZN7WorkerB11workerBodyBEPv+0x20>
    80003888:	00170713          	addi	a4,a4,1
    8000388c:	ff1ff06f          	j	8000387c <_ZN7WorkerB11workerBodyBEPv+0x3c>
    for (uint64 i = 0; i < 16; i++) {
    80003890:	00190913          	addi	s2,s2,1
    80003894:	00f00793          	li	a5,15
    80003898:	0527e063          	bltu	a5,s2,800038d8 <_ZN7WorkerB11workerBodyBEPv+0x98>
        printString("B: i="); printInt(i); printString("\n");
    8000389c:	00006517          	auipc	a0,0x6
    800038a0:	99450513          	addi	a0,a0,-1644 # 80009230 <CONSOLE_STATUS+0x220>
    800038a4:	00002097          	auipc	ra,0x2
    800038a8:	de0080e7          	jalr	-544(ra) # 80005684 <_Z11printStringPKc>
    800038ac:	00000613          	li	a2,0
    800038b0:	00a00593          	li	a1,10
    800038b4:	0009051b          	sext.w	a0,s2
    800038b8:	00002097          	auipc	ra,0x2
    800038bc:	f7c080e7          	jalr	-132(ra) # 80005834 <_Z8printIntiii>
    800038c0:	00006517          	auipc	a0,0x6
    800038c4:	ba850513          	addi	a0,a0,-1112 # 80009468 <CONSOLE_STATUS+0x458>
    800038c8:	00002097          	auipc	ra,0x2
    800038cc:	dbc080e7          	jalr	-580(ra) # 80005684 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    800038d0:	00000493          	li	s1,0
    800038d4:	f99ff06f          	j	8000386c <_ZN7WorkerB11workerBodyBEPv+0x2c>
        }
    }
    printString("B finished!\n");
    800038d8:	00006517          	auipc	a0,0x6
    800038dc:	96050513          	addi	a0,a0,-1696 # 80009238 <CONSOLE_STATUS+0x228>
    800038e0:	00002097          	auipc	ra,0x2
    800038e4:	da4080e7          	jalr	-604(ra) # 80005684 <_Z11printStringPKc>
    finishedB = true;
    800038e8:	00100793          	li	a5,1
    800038ec:	00008717          	auipc	a4,0x8
    800038f0:	58f70aa3          	sb	a5,1429(a4) # 8000be81 <_ZL9finishedB>
    thread_dispatch();
    800038f4:	ffffe097          	auipc	ra,0xffffe
    800038f8:	e30080e7          	jalr	-464(ra) # 80001724 <_Z15thread_dispatchv>
}
    800038fc:	01813083          	ld	ra,24(sp)
    80003900:	01013403          	ld	s0,16(sp)
    80003904:	00813483          	ld	s1,8(sp)
    80003908:	00013903          	ld	s2,0(sp)
    8000390c:	02010113          	addi	sp,sp,32
    80003910:	00008067          	ret

0000000080003914 <_ZN7WorkerC11workerBodyCEPv>:

void WorkerC::workerBodyC(void *arg) {
    80003914:	fe010113          	addi	sp,sp,-32
    80003918:	00113c23          	sd	ra,24(sp)
    8000391c:	00813823          	sd	s0,16(sp)
    80003920:	00913423          	sd	s1,8(sp)
    80003924:	01213023          	sd	s2,0(sp)
    80003928:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    8000392c:	00000493          	li	s1,0
    80003930:	0400006f          	j	80003970 <_ZN7WorkerC11workerBodyCEPv+0x5c>
    for (; i < 3; i++) {
        printString("C: i="); printInt(i); printString("\n");
    80003934:	00006517          	auipc	a0,0x6
    80003938:	91450513          	addi	a0,a0,-1772 # 80009248 <CONSOLE_STATUS+0x238>
    8000393c:	00002097          	auipc	ra,0x2
    80003940:	d48080e7          	jalr	-696(ra) # 80005684 <_Z11printStringPKc>
    80003944:	00000613          	li	a2,0
    80003948:	00a00593          	li	a1,10
    8000394c:	00048513          	mv	a0,s1
    80003950:	00002097          	auipc	ra,0x2
    80003954:	ee4080e7          	jalr	-284(ra) # 80005834 <_Z8printIntiii>
    80003958:	00006517          	auipc	a0,0x6
    8000395c:	b1050513          	addi	a0,a0,-1264 # 80009468 <CONSOLE_STATUS+0x458>
    80003960:	00002097          	auipc	ra,0x2
    80003964:	d24080e7          	jalr	-732(ra) # 80005684 <_Z11printStringPKc>
    for (; i < 3; i++) {
    80003968:	0014849b          	addiw	s1,s1,1
    8000396c:	0ff4f493          	andi	s1,s1,255
    80003970:	00200793          	li	a5,2
    80003974:	fc97f0e3          	bgeu	a5,s1,80003934 <_ZN7WorkerC11workerBodyCEPv+0x20>
    }

    printString("C: dispatch\n");
    80003978:	00006517          	auipc	a0,0x6
    8000397c:	8d850513          	addi	a0,a0,-1832 # 80009250 <CONSOLE_STATUS+0x240>
    80003980:	00002097          	auipc	ra,0x2
    80003984:	d04080e7          	jalr	-764(ra) # 80005684 <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    80003988:	00700313          	li	t1,7
    thread_dispatch();
    8000398c:	ffffe097          	auipc	ra,0xffffe
    80003990:	d98080e7          	jalr	-616(ra) # 80001724 <_Z15thread_dispatchv>

    uint64 t1 = 0;
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    80003994:	00030913          	mv	s2,t1

    printString("C: t1="); printInt(t1); printString("\n");
    80003998:	00006517          	auipc	a0,0x6
    8000399c:	8c850513          	addi	a0,a0,-1848 # 80009260 <CONSOLE_STATUS+0x250>
    800039a0:	00002097          	auipc	ra,0x2
    800039a4:	ce4080e7          	jalr	-796(ra) # 80005684 <_Z11printStringPKc>
    800039a8:	00000613          	li	a2,0
    800039ac:	00a00593          	li	a1,10
    800039b0:	0009051b          	sext.w	a0,s2
    800039b4:	00002097          	auipc	ra,0x2
    800039b8:	e80080e7          	jalr	-384(ra) # 80005834 <_Z8printIntiii>
    800039bc:	00006517          	auipc	a0,0x6
    800039c0:	aac50513          	addi	a0,a0,-1364 # 80009468 <CONSOLE_STATUS+0x458>
    800039c4:	00002097          	auipc	ra,0x2
    800039c8:	cc0080e7          	jalr	-832(ra) # 80005684 <_Z11printStringPKc>

    uint64 result = fibonacci(12);
    800039cc:	00c00513          	li	a0,12
    800039d0:	00000097          	auipc	ra,0x0
    800039d4:	d30080e7          	jalr	-720(ra) # 80003700 <_ZL9fibonaccim>
    800039d8:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    800039dc:	00006517          	auipc	a0,0x6
    800039e0:	88c50513          	addi	a0,a0,-1908 # 80009268 <CONSOLE_STATUS+0x258>
    800039e4:	00002097          	auipc	ra,0x2
    800039e8:	ca0080e7          	jalr	-864(ra) # 80005684 <_Z11printStringPKc>
    800039ec:	00000613          	li	a2,0
    800039f0:	00a00593          	li	a1,10
    800039f4:	0009051b          	sext.w	a0,s2
    800039f8:	00002097          	auipc	ra,0x2
    800039fc:	e3c080e7          	jalr	-452(ra) # 80005834 <_Z8printIntiii>
    80003a00:	00006517          	auipc	a0,0x6
    80003a04:	a6850513          	addi	a0,a0,-1432 # 80009468 <CONSOLE_STATUS+0x458>
    80003a08:	00002097          	auipc	ra,0x2
    80003a0c:	c7c080e7          	jalr	-900(ra) # 80005684 <_Z11printStringPKc>
    80003a10:	0400006f          	j	80003a50 <_ZN7WorkerC11workerBodyCEPv+0x13c>

    for (; i < 6; i++) {
        printString("C: i="); printInt(i); printString("\n");
    80003a14:	00006517          	auipc	a0,0x6
    80003a18:	83450513          	addi	a0,a0,-1996 # 80009248 <CONSOLE_STATUS+0x238>
    80003a1c:	00002097          	auipc	ra,0x2
    80003a20:	c68080e7          	jalr	-920(ra) # 80005684 <_Z11printStringPKc>
    80003a24:	00000613          	li	a2,0
    80003a28:	00a00593          	li	a1,10
    80003a2c:	00048513          	mv	a0,s1
    80003a30:	00002097          	auipc	ra,0x2
    80003a34:	e04080e7          	jalr	-508(ra) # 80005834 <_Z8printIntiii>
    80003a38:	00006517          	auipc	a0,0x6
    80003a3c:	a3050513          	addi	a0,a0,-1488 # 80009468 <CONSOLE_STATUS+0x458>
    80003a40:	00002097          	auipc	ra,0x2
    80003a44:	c44080e7          	jalr	-956(ra) # 80005684 <_Z11printStringPKc>
    for (; i < 6; i++) {
    80003a48:	0014849b          	addiw	s1,s1,1
    80003a4c:	0ff4f493          	andi	s1,s1,255
    80003a50:	00500793          	li	a5,5
    80003a54:	fc97f0e3          	bgeu	a5,s1,80003a14 <_ZN7WorkerC11workerBodyCEPv+0x100>
    }

    printString("A finished!\n");
    80003a58:	00005517          	auipc	a0,0x5
    80003a5c:	7c850513          	addi	a0,a0,1992 # 80009220 <CONSOLE_STATUS+0x210>
    80003a60:	00002097          	auipc	ra,0x2
    80003a64:	c24080e7          	jalr	-988(ra) # 80005684 <_Z11printStringPKc>
    finishedC = true;
    80003a68:	00100793          	li	a5,1
    80003a6c:	00008717          	auipc	a4,0x8
    80003a70:	40f70b23          	sb	a5,1046(a4) # 8000be82 <_ZL9finishedC>
    thread_dispatch();
    80003a74:	ffffe097          	auipc	ra,0xffffe
    80003a78:	cb0080e7          	jalr	-848(ra) # 80001724 <_Z15thread_dispatchv>
}
    80003a7c:	01813083          	ld	ra,24(sp)
    80003a80:	01013403          	ld	s0,16(sp)
    80003a84:	00813483          	ld	s1,8(sp)
    80003a88:	00013903          	ld	s2,0(sp)
    80003a8c:	02010113          	addi	sp,sp,32
    80003a90:	00008067          	ret

0000000080003a94 <_ZN7WorkerD11workerBodyDEPv>:

void WorkerD::workerBodyD(void* arg) {
    80003a94:	fe010113          	addi	sp,sp,-32
    80003a98:	00113c23          	sd	ra,24(sp)
    80003a9c:	00813823          	sd	s0,16(sp)
    80003aa0:	00913423          	sd	s1,8(sp)
    80003aa4:	01213023          	sd	s2,0(sp)
    80003aa8:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    80003aac:	00a00493          	li	s1,10
    80003ab0:	0400006f          	j	80003af0 <_ZN7WorkerD11workerBodyDEPv+0x5c>
    for (; i < 13; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80003ab4:	00005517          	auipc	a0,0x5
    80003ab8:	7c450513          	addi	a0,a0,1988 # 80009278 <CONSOLE_STATUS+0x268>
    80003abc:	00002097          	auipc	ra,0x2
    80003ac0:	bc8080e7          	jalr	-1080(ra) # 80005684 <_Z11printStringPKc>
    80003ac4:	00000613          	li	a2,0
    80003ac8:	00a00593          	li	a1,10
    80003acc:	00048513          	mv	a0,s1
    80003ad0:	00002097          	auipc	ra,0x2
    80003ad4:	d64080e7          	jalr	-668(ra) # 80005834 <_Z8printIntiii>
    80003ad8:	00006517          	auipc	a0,0x6
    80003adc:	99050513          	addi	a0,a0,-1648 # 80009468 <CONSOLE_STATUS+0x458>
    80003ae0:	00002097          	auipc	ra,0x2
    80003ae4:	ba4080e7          	jalr	-1116(ra) # 80005684 <_Z11printStringPKc>
    for (; i < 13; i++) {
    80003ae8:	0014849b          	addiw	s1,s1,1
    80003aec:	0ff4f493          	andi	s1,s1,255
    80003af0:	00c00793          	li	a5,12
    80003af4:	fc97f0e3          	bgeu	a5,s1,80003ab4 <_ZN7WorkerD11workerBodyDEPv+0x20>
    }

    printString("D: dispatch\n");
    80003af8:	00005517          	auipc	a0,0x5
    80003afc:	78850513          	addi	a0,a0,1928 # 80009280 <CONSOLE_STATUS+0x270>
    80003b00:	00002097          	auipc	ra,0x2
    80003b04:	b84080e7          	jalr	-1148(ra) # 80005684 <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    80003b08:	00500313          	li	t1,5
    thread_dispatch();
    80003b0c:	ffffe097          	auipc	ra,0xffffe
    80003b10:	c18080e7          	jalr	-1000(ra) # 80001724 <_Z15thread_dispatchv>

    uint64 result = fibonacci(16);
    80003b14:	01000513          	li	a0,16
    80003b18:	00000097          	auipc	ra,0x0
    80003b1c:	be8080e7          	jalr	-1048(ra) # 80003700 <_ZL9fibonaccim>
    80003b20:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    80003b24:	00005517          	auipc	a0,0x5
    80003b28:	76c50513          	addi	a0,a0,1900 # 80009290 <CONSOLE_STATUS+0x280>
    80003b2c:	00002097          	auipc	ra,0x2
    80003b30:	b58080e7          	jalr	-1192(ra) # 80005684 <_Z11printStringPKc>
    80003b34:	00000613          	li	a2,0
    80003b38:	00a00593          	li	a1,10
    80003b3c:	0009051b          	sext.w	a0,s2
    80003b40:	00002097          	auipc	ra,0x2
    80003b44:	cf4080e7          	jalr	-780(ra) # 80005834 <_Z8printIntiii>
    80003b48:	00006517          	auipc	a0,0x6
    80003b4c:	92050513          	addi	a0,a0,-1760 # 80009468 <CONSOLE_STATUS+0x458>
    80003b50:	00002097          	auipc	ra,0x2
    80003b54:	b34080e7          	jalr	-1228(ra) # 80005684 <_Z11printStringPKc>
    80003b58:	0400006f          	j	80003b98 <_ZN7WorkerD11workerBodyDEPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80003b5c:	00005517          	auipc	a0,0x5
    80003b60:	71c50513          	addi	a0,a0,1820 # 80009278 <CONSOLE_STATUS+0x268>
    80003b64:	00002097          	auipc	ra,0x2
    80003b68:	b20080e7          	jalr	-1248(ra) # 80005684 <_Z11printStringPKc>
    80003b6c:	00000613          	li	a2,0
    80003b70:	00a00593          	li	a1,10
    80003b74:	00048513          	mv	a0,s1
    80003b78:	00002097          	auipc	ra,0x2
    80003b7c:	cbc080e7          	jalr	-836(ra) # 80005834 <_Z8printIntiii>
    80003b80:	00006517          	auipc	a0,0x6
    80003b84:	8e850513          	addi	a0,a0,-1816 # 80009468 <CONSOLE_STATUS+0x458>
    80003b88:	00002097          	auipc	ra,0x2
    80003b8c:	afc080e7          	jalr	-1284(ra) # 80005684 <_Z11printStringPKc>
    for (; i < 16; i++) {
    80003b90:	0014849b          	addiw	s1,s1,1
    80003b94:	0ff4f493          	andi	s1,s1,255
    80003b98:	00f00793          	li	a5,15
    80003b9c:	fc97f0e3          	bgeu	a5,s1,80003b5c <_ZN7WorkerD11workerBodyDEPv+0xc8>
    }

    printString("D finished!\n");
    80003ba0:	00005517          	auipc	a0,0x5
    80003ba4:	70050513          	addi	a0,a0,1792 # 800092a0 <CONSOLE_STATUS+0x290>
    80003ba8:	00002097          	auipc	ra,0x2
    80003bac:	adc080e7          	jalr	-1316(ra) # 80005684 <_Z11printStringPKc>
    finishedD = true;
    80003bb0:	00100793          	li	a5,1
    80003bb4:	00008717          	auipc	a4,0x8
    80003bb8:	2cf707a3          	sb	a5,719(a4) # 8000be83 <_ZL9finishedD>
    thread_dispatch();
    80003bbc:	ffffe097          	auipc	ra,0xffffe
    80003bc0:	b68080e7          	jalr	-1176(ra) # 80001724 <_Z15thread_dispatchv>
}
    80003bc4:	01813083          	ld	ra,24(sp)
    80003bc8:	01013403          	ld	s0,16(sp)
    80003bcc:	00813483          	ld	s1,8(sp)
    80003bd0:	00013903          	ld	s2,0(sp)
    80003bd4:	02010113          	addi	sp,sp,32
    80003bd8:	00008067          	ret

0000000080003bdc <_Z20Threads_CPP_API_testv>:


void Threads_CPP_API_test() {
    80003bdc:	fc010113          	addi	sp,sp,-64
    80003be0:	02113c23          	sd	ra,56(sp)
    80003be4:	02813823          	sd	s0,48(sp)
    80003be8:	02913423          	sd	s1,40(sp)
    80003bec:	03213023          	sd	s2,32(sp)
    80003bf0:	04010413          	addi	s0,sp,64
    Thread* threads[4];

    threads[0] = new WorkerA();
    80003bf4:	02000513          	li	a0,32
    80003bf8:	ffffe097          	auipc	ra,0xffffe
    80003bfc:	510080e7          	jalr	1296(ra) # 80002108 <_Znwm>
    80003c00:	00050493          	mv	s1,a0
    WorkerA():Thread() {}
    80003c04:	ffffe097          	auipc	ra,0xffffe
    80003c08:	63c080e7          	jalr	1596(ra) # 80002240 <_ZN6ThreadC1Ev>
    80003c0c:	00008797          	auipc	a5,0x8
    80003c10:	d7c78793          	addi	a5,a5,-644 # 8000b988 <_ZTV7WorkerA+0x10>
    80003c14:	00f4b023          	sd	a5,0(s1)
    threads[0] = new WorkerA();
    80003c18:	fc943023          	sd	s1,-64(s0)
    printString("ThreadA created\n");
    80003c1c:	00005517          	auipc	a0,0x5
    80003c20:	69450513          	addi	a0,a0,1684 # 800092b0 <CONSOLE_STATUS+0x2a0>
    80003c24:	00002097          	auipc	ra,0x2
    80003c28:	a60080e7          	jalr	-1440(ra) # 80005684 <_Z11printStringPKc>

    threads[1] = new WorkerB();
    80003c2c:	02000513          	li	a0,32
    80003c30:	ffffe097          	auipc	ra,0xffffe
    80003c34:	4d8080e7          	jalr	1240(ra) # 80002108 <_Znwm>
    80003c38:	00050493          	mv	s1,a0
    WorkerB():Thread() {}
    80003c3c:	ffffe097          	auipc	ra,0xffffe
    80003c40:	604080e7          	jalr	1540(ra) # 80002240 <_ZN6ThreadC1Ev>
    80003c44:	00008797          	auipc	a5,0x8
    80003c48:	d6c78793          	addi	a5,a5,-660 # 8000b9b0 <_ZTV7WorkerB+0x10>
    80003c4c:	00f4b023          	sd	a5,0(s1)
    threads[1] = new WorkerB();
    80003c50:	fc943423          	sd	s1,-56(s0)
    printString("ThreadB created\n");
    80003c54:	00005517          	auipc	a0,0x5
    80003c58:	67450513          	addi	a0,a0,1652 # 800092c8 <CONSOLE_STATUS+0x2b8>
    80003c5c:	00002097          	auipc	ra,0x2
    80003c60:	a28080e7          	jalr	-1496(ra) # 80005684 <_Z11printStringPKc>

    threads[2] = new WorkerC();
    80003c64:	02000513          	li	a0,32
    80003c68:	ffffe097          	auipc	ra,0xffffe
    80003c6c:	4a0080e7          	jalr	1184(ra) # 80002108 <_Znwm>
    80003c70:	00050493          	mv	s1,a0
    WorkerC():Thread() {}
    80003c74:	ffffe097          	auipc	ra,0xffffe
    80003c78:	5cc080e7          	jalr	1484(ra) # 80002240 <_ZN6ThreadC1Ev>
    80003c7c:	00008797          	auipc	a5,0x8
    80003c80:	d5c78793          	addi	a5,a5,-676 # 8000b9d8 <_ZTV7WorkerC+0x10>
    80003c84:	00f4b023          	sd	a5,0(s1)
    threads[2] = new WorkerC();
    80003c88:	fc943823          	sd	s1,-48(s0)
    printString("ThreadC created\n");
    80003c8c:	00005517          	auipc	a0,0x5
    80003c90:	65450513          	addi	a0,a0,1620 # 800092e0 <CONSOLE_STATUS+0x2d0>
    80003c94:	00002097          	auipc	ra,0x2
    80003c98:	9f0080e7          	jalr	-1552(ra) # 80005684 <_Z11printStringPKc>

    threads[3] = new WorkerD();
    80003c9c:	02000513          	li	a0,32
    80003ca0:	ffffe097          	auipc	ra,0xffffe
    80003ca4:	468080e7          	jalr	1128(ra) # 80002108 <_Znwm>
    80003ca8:	00050493          	mv	s1,a0
    WorkerD():Thread() {}
    80003cac:	ffffe097          	auipc	ra,0xffffe
    80003cb0:	594080e7          	jalr	1428(ra) # 80002240 <_ZN6ThreadC1Ev>
    80003cb4:	00008797          	auipc	a5,0x8
    80003cb8:	d4c78793          	addi	a5,a5,-692 # 8000ba00 <_ZTV7WorkerD+0x10>
    80003cbc:	00f4b023          	sd	a5,0(s1)
    threads[3] = new WorkerD();
    80003cc0:	fc943c23          	sd	s1,-40(s0)
    printString("ThreadD created\n");
    80003cc4:	00005517          	auipc	a0,0x5
    80003cc8:	63450513          	addi	a0,a0,1588 # 800092f8 <CONSOLE_STATUS+0x2e8>
    80003ccc:	00002097          	auipc	ra,0x2
    80003cd0:	9b8080e7          	jalr	-1608(ra) # 80005684 <_Z11printStringPKc>

    for(int i=0; i<4; i++) {
    80003cd4:	00000493          	li	s1,0
    80003cd8:	00300793          	li	a5,3
    80003cdc:	0297c663          	blt	a5,s1,80003d08 <_Z20Threads_CPP_API_testv+0x12c>
        threads[i]->start();
    80003ce0:	00349793          	slli	a5,s1,0x3
    80003ce4:	fe040713          	addi	a4,s0,-32
    80003ce8:	00f707b3          	add	a5,a4,a5
    80003cec:	fe07b503          	ld	a0,-32(a5)
    80003cf0:	ffffe097          	auipc	ra,0xffffe
    80003cf4:	580080e7          	jalr	1408(ra) # 80002270 <_ZN6Thread5startEv>
    for(int i=0; i<4; i++) {
    80003cf8:	0014849b          	addiw	s1,s1,1
    80003cfc:	fddff06f          	j	80003cd8 <_Z20Threads_CPP_API_testv+0xfc>
    }

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        Thread::dispatch();
    80003d00:	ffffe097          	auipc	ra,0xffffe
    80003d04:	5b8080e7          	jalr	1464(ra) # 800022b8 <_ZN6Thread8dispatchEv>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    80003d08:	00008797          	auipc	a5,0x8
    80003d0c:	1787c783          	lbu	a5,376(a5) # 8000be80 <_ZL9finishedA>
    80003d10:	fe0788e3          	beqz	a5,80003d00 <_Z20Threads_CPP_API_testv+0x124>
    80003d14:	00008797          	auipc	a5,0x8
    80003d18:	16d7c783          	lbu	a5,365(a5) # 8000be81 <_ZL9finishedB>
    80003d1c:	fe0782e3          	beqz	a5,80003d00 <_Z20Threads_CPP_API_testv+0x124>
    80003d20:	00008797          	auipc	a5,0x8
    80003d24:	1627c783          	lbu	a5,354(a5) # 8000be82 <_ZL9finishedC>
    80003d28:	fc078ce3          	beqz	a5,80003d00 <_Z20Threads_CPP_API_testv+0x124>
    80003d2c:	00008797          	auipc	a5,0x8
    80003d30:	1577c783          	lbu	a5,343(a5) # 8000be83 <_ZL9finishedD>
    80003d34:	fc0786e3          	beqz	a5,80003d00 <_Z20Threads_CPP_API_testv+0x124>
    80003d38:	fc040493          	addi	s1,s0,-64
    80003d3c:	0080006f          	j	80003d44 <_Z20Threads_CPP_API_testv+0x168>
    }

    for (auto thread: threads) { delete thread; }
    80003d40:	00848493          	addi	s1,s1,8
    80003d44:	fe040793          	addi	a5,s0,-32
    80003d48:	08f48663          	beq	s1,a5,80003dd4 <_Z20Threads_CPP_API_testv+0x1f8>
    80003d4c:	0004b503          	ld	a0,0(s1)
    80003d50:	fe0508e3          	beqz	a0,80003d40 <_Z20Threads_CPP_API_testv+0x164>
    80003d54:	00053783          	ld	a5,0(a0)
    80003d58:	0087b783          	ld	a5,8(a5)
    80003d5c:	000780e7          	jalr	a5
    80003d60:	fe1ff06f          	j	80003d40 <_Z20Threads_CPP_API_testv+0x164>
    80003d64:	00050913          	mv	s2,a0
    threads[0] = new WorkerA();
    80003d68:	00048513          	mv	a0,s1
    80003d6c:	ffffe097          	auipc	ra,0xffffe
    80003d70:	3c4080e7          	jalr	964(ra) # 80002130 <_ZdlPv>
    80003d74:	00090513          	mv	a0,s2
    80003d78:	00009097          	auipc	ra,0x9
    80003d7c:	210080e7          	jalr	528(ra) # 8000cf88 <_Unwind_Resume>
    80003d80:	00050913          	mv	s2,a0
    threads[1] = new WorkerB();
    80003d84:	00048513          	mv	a0,s1
    80003d88:	ffffe097          	auipc	ra,0xffffe
    80003d8c:	3a8080e7          	jalr	936(ra) # 80002130 <_ZdlPv>
    80003d90:	00090513          	mv	a0,s2
    80003d94:	00009097          	auipc	ra,0x9
    80003d98:	1f4080e7          	jalr	500(ra) # 8000cf88 <_Unwind_Resume>
    80003d9c:	00050913          	mv	s2,a0
    threads[2] = new WorkerC();
    80003da0:	00048513          	mv	a0,s1
    80003da4:	ffffe097          	auipc	ra,0xffffe
    80003da8:	38c080e7          	jalr	908(ra) # 80002130 <_ZdlPv>
    80003dac:	00090513          	mv	a0,s2
    80003db0:	00009097          	auipc	ra,0x9
    80003db4:	1d8080e7          	jalr	472(ra) # 8000cf88 <_Unwind_Resume>
    80003db8:	00050913          	mv	s2,a0
    threads[3] = new WorkerD();
    80003dbc:	00048513          	mv	a0,s1
    80003dc0:	ffffe097          	auipc	ra,0xffffe
    80003dc4:	370080e7          	jalr	880(ra) # 80002130 <_ZdlPv>
    80003dc8:	00090513          	mv	a0,s2
    80003dcc:	00009097          	auipc	ra,0x9
    80003dd0:	1bc080e7          	jalr	444(ra) # 8000cf88 <_Unwind_Resume>
}
    80003dd4:	03813083          	ld	ra,56(sp)
    80003dd8:	03013403          	ld	s0,48(sp)
    80003ddc:	02813483          	ld	s1,40(sp)
    80003de0:	02013903          	ld	s2,32(sp)
    80003de4:	04010113          	addi	sp,sp,64
    80003de8:	00008067          	ret

0000000080003dec <_ZN7WorkerAD1Ev>:
class WorkerA: public Thread {
    80003dec:	ff010113          	addi	sp,sp,-16
    80003df0:	00113423          	sd	ra,8(sp)
    80003df4:	00813023          	sd	s0,0(sp)
    80003df8:	01010413          	addi	s0,sp,16
    80003dfc:	00008797          	auipc	a5,0x8
    80003e00:	b8c78793          	addi	a5,a5,-1140 # 8000b988 <_ZTV7WorkerA+0x10>
    80003e04:	00f53023          	sd	a5,0(a0)
    80003e08:	ffffe097          	auipc	ra,0xffffe
    80003e0c:	268080e7          	jalr	616(ra) # 80002070 <_ZN6ThreadD1Ev>
    80003e10:	00813083          	ld	ra,8(sp)
    80003e14:	00013403          	ld	s0,0(sp)
    80003e18:	01010113          	addi	sp,sp,16
    80003e1c:	00008067          	ret

0000000080003e20 <_ZN7WorkerAD0Ev>:
    80003e20:	fe010113          	addi	sp,sp,-32
    80003e24:	00113c23          	sd	ra,24(sp)
    80003e28:	00813823          	sd	s0,16(sp)
    80003e2c:	00913423          	sd	s1,8(sp)
    80003e30:	02010413          	addi	s0,sp,32
    80003e34:	00050493          	mv	s1,a0
    80003e38:	00008797          	auipc	a5,0x8
    80003e3c:	b5078793          	addi	a5,a5,-1200 # 8000b988 <_ZTV7WorkerA+0x10>
    80003e40:	00f53023          	sd	a5,0(a0)
    80003e44:	ffffe097          	auipc	ra,0xffffe
    80003e48:	22c080e7          	jalr	556(ra) # 80002070 <_ZN6ThreadD1Ev>
    80003e4c:	00048513          	mv	a0,s1
    80003e50:	ffffe097          	auipc	ra,0xffffe
    80003e54:	2e0080e7          	jalr	736(ra) # 80002130 <_ZdlPv>
    80003e58:	01813083          	ld	ra,24(sp)
    80003e5c:	01013403          	ld	s0,16(sp)
    80003e60:	00813483          	ld	s1,8(sp)
    80003e64:	02010113          	addi	sp,sp,32
    80003e68:	00008067          	ret

0000000080003e6c <_ZN7WorkerBD1Ev>:
class WorkerB: public Thread {
    80003e6c:	ff010113          	addi	sp,sp,-16
    80003e70:	00113423          	sd	ra,8(sp)
    80003e74:	00813023          	sd	s0,0(sp)
    80003e78:	01010413          	addi	s0,sp,16
    80003e7c:	00008797          	auipc	a5,0x8
    80003e80:	b3478793          	addi	a5,a5,-1228 # 8000b9b0 <_ZTV7WorkerB+0x10>
    80003e84:	00f53023          	sd	a5,0(a0)
    80003e88:	ffffe097          	auipc	ra,0xffffe
    80003e8c:	1e8080e7          	jalr	488(ra) # 80002070 <_ZN6ThreadD1Ev>
    80003e90:	00813083          	ld	ra,8(sp)
    80003e94:	00013403          	ld	s0,0(sp)
    80003e98:	01010113          	addi	sp,sp,16
    80003e9c:	00008067          	ret

0000000080003ea0 <_ZN7WorkerBD0Ev>:
    80003ea0:	fe010113          	addi	sp,sp,-32
    80003ea4:	00113c23          	sd	ra,24(sp)
    80003ea8:	00813823          	sd	s0,16(sp)
    80003eac:	00913423          	sd	s1,8(sp)
    80003eb0:	02010413          	addi	s0,sp,32
    80003eb4:	00050493          	mv	s1,a0
    80003eb8:	00008797          	auipc	a5,0x8
    80003ebc:	af878793          	addi	a5,a5,-1288 # 8000b9b0 <_ZTV7WorkerB+0x10>
    80003ec0:	00f53023          	sd	a5,0(a0)
    80003ec4:	ffffe097          	auipc	ra,0xffffe
    80003ec8:	1ac080e7          	jalr	428(ra) # 80002070 <_ZN6ThreadD1Ev>
    80003ecc:	00048513          	mv	a0,s1
    80003ed0:	ffffe097          	auipc	ra,0xffffe
    80003ed4:	260080e7          	jalr	608(ra) # 80002130 <_ZdlPv>
    80003ed8:	01813083          	ld	ra,24(sp)
    80003edc:	01013403          	ld	s0,16(sp)
    80003ee0:	00813483          	ld	s1,8(sp)
    80003ee4:	02010113          	addi	sp,sp,32
    80003ee8:	00008067          	ret

0000000080003eec <_ZN7WorkerCD1Ev>:
class WorkerC: public Thread {
    80003eec:	ff010113          	addi	sp,sp,-16
    80003ef0:	00113423          	sd	ra,8(sp)
    80003ef4:	00813023          	sd	s0,0(sp)
    80003ef8:	01010413          	addi	s0,sp,16
    80003efc:	00008797          	auipc	a5,0x8
    80003f00:	adc78793          	addi	a5,a5,-1316 # 8000b9d8 <_ZTV7WorkerC+0x10>
    80003f04:	00f53023          	sd	a5,0(a0)
    80003f08:	ffffe097          	auipc	ra,0xffffe
    80003f0c:	168080e7          	jalr	360(ra) # 80002070 <_ZN6ThreadD1Ev>
    80003f10:	00813083          	ld	ra,8(sp)
    80003f14:	00013403          	ld	s0,0(sp)
    80003f18:	01010113          	addi	sp,sp,16
    80003f1c:	00008067          	ret

0000000080003f20 <_ZN7WorkerCD0Ev>:
    80003f20:	fe010113          	addi	sp,sp,-32
    80003f24:	00113c23          	sd	ra,24(sp)
    80003f28:	00813823          	sd	s0,16(sp)
    80003f2c:	00913423          	sd	s1,8(sp)
    80003f30:	02010413          	addi	s0,sp,32
    80003f34:	00050493          	mv	s1,a0
    80003f38:	00008797          	auipc	a5,0x8
    80003f3c:	aa078793          	addi	a5,a5,-1376 # 8000b9d8 <_ZTV7WorkerC+0x10>
    80003f40:	00f53023          	sd	a5,0(a0)
    80003f44:	ffffe097          	auipc	ra,0xffffe
    80003f48:	12c080e7          	jalr	300(ra) # 80002070 <_ZN6ThreadD1Ev>
    80003f4c:	00048513          	mv	a0,s1
    80003f50:	ffffe097          	auipc	ra,0xffffe
    80003f54:	1e0080e7          	jalr	480(ra) # 80002130 <_ZdlPv>
    80003f58:	01813083          	ld	ra,24(sp)
    80003f5c:	01013403          	ld	s0,16(sp)
    80003f60:	00813483          	ld	s1,8(sp)
    80003f64:	02010113          	addi	sp,sp,32
    80003f68:	00008067          	ret

0000000080003f6c <_ZN7WorkerDD1Ev>:
class WorkerD: public Thread {
    80003f6c:	ff010113          	addi	sp,sp,-16
    80003f70:	00113423          	sd	ra,8(sp)
    80003f74:	00813023          	sd	s0,0(sp)
    80003f78:	01010413          	addi	s0,sp,16
    80003f7c:	00008797          	auipc	a5,0x8
    80003f80:	a8478793          	addi	a5,a5,-1404 # 8000ba00 <_ZTV7WorkerD+0x10>
    80003f84:	00f53023          	sd	a5,0(a0)
    80003f88:	ffffe097          	auipc	ra,0xffffe
    80003f8c:	0e8080e7          	jalr	232(ra) # 80002070 <_ZN6ThreadD1Ev>
    80003f90:	00813083          	ld	ra,8(sp)
    80003f94:	00013403          	ld	s0,0(sp)
    80003f98:	01010113          	addi	sp,sp,16
    80003f9c:	00008067          	ret

0000000080003fa0 <_ZN7WorkerDD0Ev>:
    80003fa0:	fe010113          	addi	sp,sp,-32
    80003fa4:	00113c23          	sd	ra,24(sp)
    80003fa8:	00813823          	sd	s0,16(sp)
    80003fac:	00913423          	sd	s1,8(sp)
    80003fb0:	02010413          	addi	s0,sp,32
    80003fb4:	00050493          	mv	s1,a0
    80003fb8:	00008797          	auipc	a5,0x8
    80003fbc:	a4878793          	addi	a5,a5,-1464 # 8000ba00 <_ZTV7WorkerD+0x10>
    80003fc0:	00f53023          	sd	a5,0(a0)
    80003fc4:	ffffe097          	auipc	ra,0xffffe
    80003fc8:	0ac080e7          	jalr	172(ra) # 80002070 <_ZN6ThreadD1Ev>
    80003fcc:	00048513          	mv	a0,s1
    80003fd0:	ffffe097          	auipc	ra,0xffffe
    80003fd4:	160080e7          	jalr	352(ra) # 80002130 <_ZdlPv>
    80003fd8:	01813083          	ld	ra,24(sp)
    80003fdc:	01013403          	ld	s0,16(sp)
    80003fe0:	00813483          	ld	s1,8(sp)
    80003fe4:	02010113          	addi	sp,sp,32
    80003fe8:	00008067          	ret

0000000080003fec <_ZN7WorkerA3runEv>:
    void run() override {
    80003fec:	ff010113          	addi	sp,sp,-16
    80003ff0:	00113423          	sd	ra,8(sp)
    80003ff4:	00813023          	sd	s0,0(sp)
    80003ff8:	01010413          	addi	s0,sp,16
        workerBodyA(nullptr);
    80003ffc:	00000593          	li	a1,0
    80004000:	fffff097          	auipc	ra,0xfffff
    80004004:	774080e7          	jalr	1908(ra) # 80003774 <_ZN7WorkerA11workerBodyAEPv>
    }
    80004008:	00813083          	ld	ra,8(sp)
    8000400c:	00013403          	ld	s0,0(sp)
    80004010:	01010113          	addi	sp,sp,16
    80004014:	00008067          	ret

0000000080004018 <_ZN7WorkerB3runEv>:
    void run() override {
    80004018:	ff010113          	addi	sp,sp,-16
    8000401c:	00113423          	sd	ra,8(sp)
    80004020:	00813023          	sd	s0,0(sp)
    80004024:	01010413          	addi	s0,sp,16
        workerBodyB(nullptr);
    80004028:	00000593          	li	a1,0
    8000402c:	00000097          	auipc	ra,0x0
    80004030:	814080e7          	jalr	-2028(ra) # 80003840 <_ZN7WorkerB11workerBodyBEPv>
    }
    80004034:	00813083          	ld	ra,8(sp)
    80004038:	00013403          	ld	s0,0(sp)
    8000403c:	01010113          	addi	sp,sp,16
    80004040:	00008067          	ret

0000000080004044 <_ZN7WorkerC3runEv>:
    void run() override {
    80004044:	ff010113          	addi	sp,sp,-16
    80004048:	00113423          	sd	ra,8(sp)
    8000404c:	00813023          	sd	s0,0(sp)
    80004050:	01010413          	addi	s0,sp,16
        workerBodyC(nullptr);
    80004054:	00000593          	li	a1,0
    80004058:	00000097          	auipc	ra,0x0
    8000405c:	8bc080e7          	jalr	-1860(ra) # 80003914 <_ZN7WorkerC11workerBodyCEPv>
    }
    80004060:	00813083          	ld	ra,8(sp)
    80004064:	00013403          	ld	s0,0(sp)
    80004068:	01010113          	addi	sp,sp,16
    8000406c:	00008067          	ret

0000000080004070 <_ZN7WorkerD3runEv>:
    void run() override {
    80004070:	ff010113          	addi	sp,sp,-16
    80004074:	00113423          	sd	ra,8(sp)
    80004078:	00813023          	sd	s0,0(sp)
    8000407c:	01010413          	addi	s0,sp,16
        workerBodyD(nullptr);
    80004080:	00000593          	li	a1,0
    80004084:	00000097          	auipc	ra,0x0
    80004088:	a10080e7          	jalr	-1520(ra) # 80003a94 <_ZN7WorkerD11workerBodyDEPv>
    }
    8000408c:	00813083          	ld	ra,8(sp)
    80004090:	00013403          	ld	s0,0(sp)
    80004094:	01010113          	addi	sp,sp,16
    80004098:	00008067          	ret

000000008000409c <_Z20testConsumerProducerv>:

        td->sem->signal();
    }
};

void testConsumerProducer() {
    8000409c:	f8010113          	addi	sp,sp,-128
    800040a0:	06113c23          	sd	ra,120(sp)
    800040a4:	06813823          	sd	s0,112(sp)
    800040a8:	06913423          	sd	s1,104(sp)
    800040ac:	07213023          	sd	s2,96(sp)
    800040b0:	05313c23          	sd	s3,88(sp)
    800040b4:	05413823          	sd	s4,80(sp)
    800040b8:	05513423          	sd	s5,72(sp)
    800040bc:	05613023          	sd	s6,64(sp)
    800040c0:	03713c23          	sd	s7,56(sp)
    800040c4:	03813823          	sd	s8,48(sp)
    800040c8:	03913423          	sd	s9,40(sp)
    800040cc:	08010413          	addi	s0,sp,128
    delete waitForAll;
    for (int i = 0; i < threadNum; i++) {
        delete producers[i];
    }
    delete consumer;
    delete buffer;
    800040d0:	00010c13          	mv	s8,sp
    printString("Unesite broj proizvodjaca?\n");
    800040d4:	00005517          	auipc	a0,0x5
    800040d8:	05c50513          	addi	a0,a0,92 # 80009130 <CONSOLE_STATUS+0x120>
    800040dc:	00001097          	auipc	ra,0x1
    800040e0:	5a8080e7          	jalr	1448(ra) # 80005684 <_Z11printStringPKc>
    getString(input, 30);
    800040e4:	01e00593          	li	a1,30
    800040e8:	f8040493          	addi	s1,s0,-128
    800040ec:	00048513          	mv	a0,s1
    800040f0:	00001097          	auipc	ra,0x1
    800040f4:	61c080e7          	jalr	1564(ra) # 8000570c <_Z9getStringPci>
    threadNum = stringToInt(input);
    800040f8:	00048513          	mv	a0,s1
    800040fc:	00001097          	auipc	ra,0x1
    80004100:	6e8080e7          	jalr	1768(ra) # 800057e4 <_Z11stringToIntPKc>
    80004104:	00050993          	mv	s3,a0
    printString("Unesite velicinu bafera?\n");
    80004108:	00005517          	auipc	a0,0x5
    8000410c:	04850513          	addi	a0,a0,72 # 80009150 <CONSOLE_STATUS+0x140>
    80004110:	00001097          	auipc	ra,0x1
    80004114:	574080e7          	jalr	1396(ra) # 80005684 <_Z11printStringPKc>
    getString(input, 30);
    80004118:	01e00593          	li	a1,30
    8000411c:	00048513          	mv	a0,s1
    80004120:	00001097          	auipc	ra,0x1
    80004124:	5ec080e7          	jalr	1516(ra) # 8000570c <_Z9getStringPci>
    n = stringToInt(input);
    80004128:	00048513          	mv	a0,s1
    8000412c:	00001097          	auipc	ra,0x1
    80004130:	6b8080e7          	jalr	1720(ra) # 800057e4 <_Z11stringToIntPKc>
    80004134:	00050493          	mv	s1,a0
    printString("Broj proizvodjaca ");
    80004138:	00005517          	auipc	a0,0x5
    8000413c:	03850513          	addi	a0,a0,56 # 80009170 <CONSOLE_STATUS+0x160>
    80004140:	00001097          	auipc	ra,0x1
    80004144:	544080e7          	jalr	1348(ra) # 80005684 <_Z11printStringPKc>
    printInt(threadNum);
    80004148:	00000613          	li	a2,0
    8000414c:	00a00593          	li	a1,10
    80004150:	00098513          	mv	a0,s3
    80004154:	00001097          	auipc	ra,0x1
    80004158:	6e0080e7          	jalr	1760(ra) # 80005834 <_Z8printIntiii>
    printString(" i velicina bafera ");
    8000415c:	00005517          	auipc	a0,0x5
    80004160:	02c50513          	addi	a0,a0,44 # 80009188 <CONSOLE_STATUS+0x178>
    80004164:	00001097          	auipc	ra,0x1
    80004168:	520080e7          	jalr	1312(ra) # 80005684 <_Z11printStringPKc>
    printInt(n);
    8000416c:	00000613          	li	a2,0
    80004170:	00a00593          	li	a1,10
    80004174:	00048513          	mv	a0,s1
    80004178:	00001097          	auipc	ra,0x1
    8000417c:	6bc080e7          	jalr	1724(ra) # 80005834 <_Z8printIntiii>
    printString(".\n");
    80004180:	00005517          	auipc	a0,0x5
    80004184:	02050513          	addi	a0,a0,32 # 800091a0 <CONSOLE_STATUS+0x190>
    80004188:	00001097          	auipc	ra,0x1
    8000418c:	4fc080e7          	jalr	1276(ra) # 80005684 <_Z11printStringPKc>
    if (threadNum > n) {
    80004190:	0334c463          	blt	s1,s3,800041b8 <_Z20testConsumerProducerv+0x11c>
    } else if (threadNum < 1) {
    80004194:	03305c63          	blez	s3,800041cc <_Z20testConsumerProducerv+0x130>
    BufferCPP *buffer = new BufferCPP(n);
    80004198:	03800513          	li	a0,56
    8000419c:	ffffe097          	auipc	ra,0xffffe
    800041a0:	f6c080e7          	jalr	-148(ra) # 80002108 <_Znwm>
    800041a4:	00050a93          	mv	s5,a0
    800041a8:	00048593          	mv	a1,s1
    800041ac:	00001097          	auipc	ra,0x1
    800041b0:	7a8080e7          	jalr	1960(ra) # 80005954 <_ZN9BufferCPPC1Ei>
    800041b4:	0300006f          	j	800041e4 <_Z20testConsumerProducerv+0x148>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    800041b8:	00005517          	auipc	a0,0x5
    800041bc:	ff050513          	addi	a0,a0,-16 # 800091a8 <CONSOLE_STATUS+0x198>
    800041c0:	00001097          	auipc	ra,0x1
    800041c4:	4c4080e7          	jalr	1220(ra) # 80005684 <_Z11printStringPKc>
        return;
    800041c8:	0140006f          	j	800041dc <_Z20testConsumerProducerv+0x140>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    800041cc:	00005517          	auipc	a0,0x5
    800041d0:	01c50513          	addi	a0,a0,28 # 800091e8 <CONSOLE_STATUS+0x1d8>
    800041d4:	00001097          	auipc	ra,0x1
    800041d8:	4b0080e7          	jalr	1200(ra) # 80005684 <_Z11printStringPKc>
        return;
    800041dc:	000c0113          	mv	sp,s8
    800041e0:	2140006f          	j	800043f4 <_Z20testConsumerProducerv+0x358>
    waitForAll = new Semaphore(0);
    800041e4:	01000513          	li	a0,16
    800041e8:	ffffe097          	auipc	ra,0xffffe
    800041ec:	f20080e7          	jalr	-224(ra) # 80002108 <_Znwm>
    800041f0:	00050913          	mv	s2,a0
    800041f4:	00000593          	li	a1,0
    800041f8:	ffffe097          	auipc	ra,0xffffe
    800041fc:	168080e7          	jalr	360(ra) # 80002360 <_ZN9SemaphoreC1Ej>
    80004200:	00008797          	auipc	a5,0x8
    80004204:	c927b823          	sd	s2,-880(a5) # 8000be90 <_ZL10waitForAll>
    Thread *producers[threadNum];
    80004208:	00399793          	slli	a5,s3,0x3
    8000420c:	00f78793          	addi	a5,a5,15
    80004210:	ff07f793          	andi	a5,a5,-16
    80004214:	40f10133          	sub	sp,sp,a5
    80004218:	00010a13          	mv	s4,sp
    thread_data threadData[threadNum + 1];
    8000421c:	0019871b          	addiw	a4,s3,1
    80004220:	00171793          	slli	a5,a4,0x1
    80004224:	00e787b3          	add	a5,a5,a4
    80004228:	00379793          	slli	a5,a5,0x3
    8000422c:	00f78793          	addi	a5,a5,15
    80004230:	ff07f793          	andi	a5,a5,-16
    80004234:	40f10133          	sub	sp,sp,a5
    80004238:	00010b13          	mv	s6,sp
    threadData[threadNum].id = threadNum;
    8000423c:	00199493          	slli	s1,s3,0x1
    80004240:	013484b3          	add	s1,s1,s3
    80004244:	00349493          	slli	s1,s1,0x3
    80004248:	009b04b3          	add	s1,s6,s1
    8000424c:	0134a023          	sw	s3,0(s1)
    threadData[threadNum].buffer = buffer;
    80004250:	0154b423          	sd	s5,8(s1)
    threadData[threadNum].sem = waitForAll;
    80004254:	0124b823          	sd	s2,16(s1)
    Thread *consumer = new Consumer(&threadData[threadNum]);
    80004258:	02800513          	li	a0,40
    8000425c:	ffffe097          	auipc	ra,0xffffe
    80004260:	eac080e7          	jalr	-340(ra) # 80002108 <_Znwm>
    80004264:	00050b93          	mv	s7,a0
    Consumer(thread_data *_td) : Thread(), td(_td) {}
    80004268:	ffffe097          	auipc	ra,0xffffe
    8000426c:	fd8080e7          	jalr	-40(ra) # 80002240 <_ZN6ThreadC1Ev>
    80004270:	00008797          	auipc	a5,0x8
    80004274:	80878793          	addi	a5,a5,-2040 # 8000ba78 <_ZTV8Consumer+0x10>
    80004278:	00fbb023          	sd	a5,0(s7)
    8000427c:	029bb023          	sd	s1,32(s7)
    consumer->start();
    80004280:	000b8513          	mv	a0,s7
    80004284:	ffffe097          	auipc	ra,0xffffe
    80004288:	fec080e7          	jalr	-20(ra) # 80002270 <_ZN6Thread5startEv>
    threadData[0].id = 0;
    8000428c:	000b2023          	sw	zero,0(s6)
    threadData[0].buffer = buffer;
    80004290:	015b3423          	sd	s5,8(s6)
    threadData[0].sem = waitForAll;
    80004294:	00008797          	auipc	a5,0x8
    80004298:	bfc7b783          	ld	a5,-1028(a5) # 8000be90 <_ZL10waitForAll>
    8000429c:	00fb3823          	sd	a5,16(s6)
    producers[0] = new ProducerKeyborad(&threadData[0]);
    800042a0:	02800513          	li	a0,40
    800042a4:	ffffe097          	auipc	ra,0xffffe
    800042a8:	e64080e7          	jalr	-412(ra) # 80002108 <_Znwm>
    800042ac:	00050493          	mv	s1,a0
    ProducerKeyborad(thread_data *_td) : Thread(), td(_td) {}
    800042b0:	ffffe097          	auipc	ra,0xffffe
    800042b4:	f90080e7          	jalr	-112(ra) # 80002240 <_ZN6ThreadC1Ev>
    800042b8:	00007797          	auipc	a5,0x7
    800042bc:	77078793          	addi	a5,a5,1904 # 8000ba28 <_ZTV16ProducerKeyborad+0x10>
    800042c0:	00f4b023          	sd	a5,0(s1)
    800042c4:	0364b023          	sd	s6,32(s1)
    producers[0] = new ProducerKeyborad(&threadData[0]);
    800042c8:	009a3023          	sd	s1,0(s4)
    producers[0]->start();
    800042cc:	00048513          	mv	a0,s1
    800042d0:	ffffe097          	auipc	ra,0xffffe
    800042d4:	fa0080e7          	jalr	-96(ra) # 80002270 <_ZN6Thread5startEv>
    for (int i = 1; i < threadNum; i++) {
    800042d8:	00100913          	li	s2,1
    800042dc:	0300006f          	j	8000430c <_Z20testConsumerProducerv+0x270>
    Producer(thread_data *_td) : Thread(), td(_td) {}
    800042e0:	00007797          	auipc	a5,0x7
    800042e4:	77078793          	addi	a5,a5,1904 # 8000ba50 <_ZTV8Producer+0x10>
    800042e8:	00fcb023          	sd	a5,0(s9)
    800042ec:	029cb023          	sd	s1,32(s9)
        producers[i] = new Producer(&threadData[i]);
    800042f0:	00391793          	slli	a5,s2,0x3
    800042f4:	00fa07b3          	add	a5,s4,a5
    800042f8:	0197b023          	sd	s9,0(a5)
        producers[i]->start();
    800042fc:	000c8513          	mv	a0,s9
    80004300:	ffffe097          	auipc	ra,0xffffe
    80004304:	f70080e7          	jalr	-144(ra) # 80002270 <_ZN6Thread5startEv>
    for (int i = 1; i < threadNum; i++) {
    80004308:	0019091b          	addiw	s2,s2,1
    8000430c:	05395263          	bge	s2,s3,80004350 <_Z20testConsumerProducerv+0x2b4>
        threadData[i].id = i;
    80004310:	00191493          	slli	s1,s2,0x1
    80004314:	012484b3          	add	s1,s1,s2
    80004318:	00349493          	slli	s1,s1,0x3
    8000431c:	009b04b3          	add	s1,s6,s1
    80004320:	0124a023          	sw	s2,0(s1)
        threadData[i].buffer = buffer;
    80004324:	0154b423          	sd	s5,8(s1)
        threadData[i].sem = waitForAll;
    80004328:	00008797          	auipc	a5,0x8
    8000432c:	b687b783          	ld	a5,-1176(a5) # 8000be90 <_ZL10waitForAll>
    80004330:	00f4b823          	sd	a5,16(s1)
        producers[i] = new Producer(&threadData[i]);
    80004334:	02800513          	li	a0,40
    80004338:	ffffe097          	auipc	ra,0xffffe
    8000433c:	dd0080e7          	jalr	-560(ra) # 80002108 <_Znwm>
    80004340:	00050c93          	mv	s9,a0
    Producer(thread_data *_td) : Thread(), td(_td) {}
    80004344:	ffffe097          	auipc	ra,0xffffe
    80004348:	efc080e7          	jalr	-260(ra) # 80002240 <_ZN6ThreadC1Ev>
    8000434c:	f95ff06f          	j	800042e0 <_Z20testConsumerProducerv+0x244>
    Thread::dispatch();
    80004350:	ffffe097          	auipc	ra,0xffffe
    80004354:	f68080e7          	jalr	-152(ra) # 800022b8 <_ZN6Thread8dispatchEv>
    for (int i = 0; i <= threadNum; i++) {
    80004358:	00000493          	li	s1,0
    8000435c:	0099ce63          	blt	s3,s1,80004378 <_Z20testConsumerProducerv+0x2dc>
        waitForAll->wait();
    80004360:	00008517          	auipc	a0,0x8
    80004364:	b3053503          	ld	a0,-1232(a0) # 8000be90 <_ZL10waitForAll>
    80004368:	ffffe097          	auipc	ra,0xffffe
    8000436c:	034080e7          	jalr	52(ra) # 8000239c <_ZN9Semaphore4waitEv>
    for (int i = 0; i <= threadNum; i++) {
    80004370:	0014849b          	addiw	s1,s1,1
    80004374:	fe9ff06f          	j	8000435c <_Z20testConsumerProducerv+0x2c0>
    delete waitForAll;
    80004378:	00008517          	auipc	a0,0x8
    8000437c:	b1853503          	ld	a0,-1256(a0) # 8000be90 <_ZL10waitForAll>
    80004380:	00050863          	beqz	a0,80004390 <_Z20testConsumerProducerv+0x2f4>
    80004384:	00053783          	ld	a5,0(a0)
    80004388:	0087b783          	ld	a5,8(a5)
    8000438c:	000780e7          	jalr	a5
    for (int i = 0; i <= threadNum; i++) {
    80004390:	00000493          	li	s1,0
    80004394:	0080006f          	j	8000439c <_Z20testConsumerProducerv+0x300>
    for (int i = 0; i < threadNum; i++) {
    80004398:	0014849b          	addiw	s1,s1,1
    8000439c:	0334d263          	bge	s1,s3,800043c0 <_Z20testConsumerProducerv+0x324>
        delete producers[i];
    800043a0:	00349793          	slli	a5,s1,0x3
    800043a4:	00fa07b3          	add	a5,s4,a5
    800043a8:	0007b503          	ld	a0,0(a5)
    800043ac:	fe0506e3          	beqz	a0,80004398 <_Z20testConsumerProducerv+0x2fc>
    800043b0:	00053783          	ld	a5,0(a0)
    800043b4:	0087b783          	ld	a5,8(a5)
    800043b8:	000780e7          	jalr	a5
    800043bc:	fddff06f          	j	80004398 <_Z20testConsumerProducerv+0x2fc>
    delete consumer;
    800043c0:	000b8a63          	beqz	s7,800043d4 <_Z20testConsumerProducerv+0x338>
    800043c4:	000bb783          	ld	a5,0(s7)
    800043c8:	0087b783          	ld	a5,8(a5)
    800043cc:	000b8513          	mv	a0,s7
    800043d0:	000780e7          	jalr	a5
    delete buffer;
    800043d4:	000a8e63          	beqz	s5,800043f0 <_Z20testConsumerProducerv+0x354>
    800043d8:	000a8513          	mv	a0,s5
    800043dc:	00002097          	auipc	ra,0x2
    800043e0:	870080e7          	jalr	-1936(ra) # 80005c4c <_ZN9BufferCPPD1Ev>
    800043e4:	000a8513          	mv	a0,s5
    800043e8:	ffffe097          	auipc	ra,0xffffe
    800043ec:	d48080e7          	jalr	-696(ra) # 80002130 <_ZdlPv>
    800043f0:	000c0113          	mv	sp,s8
}
    800043f4:	f8040113          	addi	sp,s0,-128
    800043f8:	07813083          	ld	ra,120(sp)
    800043fc:	07013403          	ld	s0,112(sp)
    80004400:	06813483          	ld	s1,104(sp)
    80004404:	06013903          	ld	s2,96(sp)
    80004408:	05813983          	ld	s3,88(sp)
    8000440c:	05013a03          	ld	s4,80(sp)
    80004410:	04813a83          	ld	s5,72(sp)
    80004414:	04013b03          	ld	s6,64(sp)
    80004418:	03813b83          	ld	s7,56(sp)
    8000441c:	03013c03          	ld	s8,48(sp)
    80004420:	02813c83          	ld	s9,40(sp)
    80004424:	08010113          	addi	sp,sp,128
    80004428:	00008067          	ret
    8000442c:	00050493          	mv	s1,a0
    BufferCPP *buffer = new BufferCPP(n);
    80004430:	000a8513          	mv	a0,s5
    80004434:	ffffe097          	auipc	ra,0xffffe
    80004438:	cfc080e7          	jalr	-772(ra) # 80002130 <_ZdlPv>
    8000443c:	00048513          	mv	a0,s1
    80004440:	00009097          	auipc	ra,0x9
    80004444:	b48080e7          	jalr	-1208(ra) # 8000cf88 <_Unwind_Resume>
    80004448:	00050493          	mv	s1,a0
    waitForAll = new Semaphore(0);
    8000444c:	00090513          	mv	a0,s2
    80004450:	ffffe097          	auipc	ra,0xffffe
    80004454:	ce0080e7          	jalr	-800(ra) # 80002130 <_ZdlPv>
    80004458:	00048513          	mv	a0,s1
    8000445c:	00009097          	auipc	ra,0x9
    80004460:	b2c080e7          	jalr	-1236(ra) # 8000cf88 <_Unwind_Resume>
    80004464:	00050493          	mv	s1,a0
    Thread *consumer = new Consumer(&threadData[threadNum]);
    80004468:	000b8513          	mv	a0,s7
    8000446c:	ffffe097          	auipc	ra,0xffffe
    80004470:	cc4080e7          	jalr	-828(ra) # 80002130 <_ZdlPv>
    80004474:	00048513          	mv	a0,s1
    80004478:	00009097          	auipc	ra,0x9
    8000447c:	b10080e7          	jalr	-1264(ra) # 8000cf88 <_Unwind_Resume>
    80004480:	00050913          	mv	s2,a0
    producers[0] = new ProducerKeyborad(&threadData[0]);
    80004484:	00048513          	mv	a0,s1
    80004488:	ffffe097          	auipc	ra,0xffffe
    8000448c:	ca8080e7          	jalr	-856(ra) # 80002130 <_ZdlPv>
    80004490:	00090513          	mv	a0,s2
    80004494:	00009097          	auipc	ra,0x9
    80004498:	af4080e7          	jalr	-1292(ra) # 8000cf88 <_Unwind_Resume>
    8000449c:	00050493          	mv	s1,a0
        producers[i] = new Producer(&threadData[i]);
    800044a0:	000c8513          	mv	a0,s9
    800044a4:	ffffe097          	auipc	ra,0xffffe
    800044a8:	c8c080e7          	jalr	-884(ra) # 80002130 <_ZdlPv>
    800044ac:	00048513          	mv	a0,s1
    800044b0:	00009097          	auipc	ra,0x9
    800044b4:	ad8080e7          	jalr	-1320(ra) # 8000cf88 <_Unwind_Resume>

00000000800044b8 <_ZN8Consumer3runEv>:
    void run() override {
    800044b8:	fd010113          	addi	sp,sp,-48
    800044bc:	02113423          	sd	ra,40(sp)
    800044c0:	02813023          	sd	s0,32(sp)
    800044c4:	00913c23          	sd	s1,24(sp)
    800044c8:	01213823          	sd	s2,16(sp)
    800044cc:	01313423          	sd	s3,8(sp)
    800044d0:	03010413          	addi	s0,sp,48
    800044d4:	00050913          	mv	s2,a0
        int i = 0;
    800044d8:	00000993          	li	s3,0
    800044dc:	0100006f          	j	800044ec <_ZN8Consumer3runEv+0x34>
                Console::putc('\n');
    800044e0:	00a00513          	li	a0,10
    800044e4:	ffffe097          	auipc	ra,0xffffe
    800044e8:	d04080e7          	jalr	-764(ra) # 800021e8 <_ZN7Console4putcEc>
        while (!threadEnd) {
    800044ec:	00008797          	auipc	a5,0x8
    800044f0:	99c7a783          	lw	a5,-1636(a5) # 8000be88 <_ZL9threadEnd>
    800044f4:	04079a63          	bnez	a5,80004548 <_ZN8Consumer3runEv+0x90>
            int key = td->buffer->get();
    800044f8:	02093783          	ld	a5,32(s2)
    800044fc:	0087b503          	ld	a0,8(a5)
    80004500:	00001097          	auipc	ra,0x1
    80004504:	638080e7          	jalr	1592(ra) # 80005b38 <_ZN9BufferCPP3getEv>
            i++;
    80004508:	0019849b          	addiw	s1,s3,1
    8000450c:	0004899b          	sext.w	s3,s1
            Console::putc(key);
    80004510:	0ff57513          	andi	a0,a0,255
    80004514:	ffffe097          	auipc	ra,0xffffe
    80004518:	cd4080e7          	jalr	-812(ra) # 800021e8 <_ZN7Console4putcEc>
            if (i % 80 == 0) {
    8000451c:	05000793          	li	a5,80
    80004520:	02f4e4bb          	remw	s1,s1,a5
    80004524:	fc0494e3          	bnez	s1,800044ec <_ZN8Consumer3runEv+0x34>
    80004528:	fb9ff06f          	j	800044e0 <_ZN8Consumer3runEv+0x28>
            int key = td->buffer->get();
    8000452c:	02093783          	ld	a5,32(s2)
    80004530:	0087b503          	ld	a0,8(a5)
    80004534:	00001097          	auipc	ra,0x1
    80004538:	604080e7          	jalr	1540(ra) # 80005b38 <_ZN9BufferCPP3getEv>
            Console::putc(key);
    8000453c:	0ff57513          	andi	a0,a0,255
    80004540:	ffffe097          	auipc	ra,0xffffe
    80004544:	ca8080e7          	jalr	-856(ra) # 800021e8 <_ZN7Console4putcEc>
        while (td->buffer->getCnt() > 0) {
    80004548:	02093783          	ld	a5,32(s2)
    8000454c:	0087b503          	ld	a0,8(a5)
    80004550:	00001097          	auipc	ra,0x1
    80004554:	674080e7          	jalr	1652(ra) # 80005bc4 <_ZN9BufferCPP6getCntEv>
    80004558:	fca04ae3          	bgtz	a0,8000452c <_ZN8Consumer3runEv+0x74>
        td->sem->signal();
    8000455c:	02093783          	ld	a5,32(s2)
    80004560:	0107b503          	ld	a0,16(a5)
    80004564:	ffffe097          	auipc	ra,0xffffe
    80004568:	e64080e7          	jalr	-412(ra) # 800023c8 <_ZN9Semaphore6signalEv>
    }
    8000456c:	02813083          	ld	ra,40(sp)
    80004570:	02013403          	ld	s0,32(sp)
    80004574:	01813483          	ld	s1,24(sp)
    80004578:	01013903          	ld	s2,16(sp)
    8000457c:	00813983          	ld	s3,8(sp)
    80004580:	03010113          	addi	sp,sp,48
    80004584:	00008067          	ret

0000000080004588 <_ZN8ConsumerD1Ev>:
class Consumer : public Thread {
    80004588:	ff010113          	addi	sp,sp,-16
    8000458c:	00113423          	sd	ra,8(sp)
    80004590:	00813023          	sd	s0,0(sp)
    80004594:	01010413          	addi	s0,sp,16
    80004598:	00007797          	auipc	a5,0x7
    8000459c:	4e078793          	addi	a5,a5,1248 # 8000ba78 <_ZTV8Consumer+0x10>
    800045a0:	00f53023          	sd	a5,0(a0)
    800045a4:	ffffe097          	auipc	ra,0xffffe
    800045a8:	acc080e7          	jalr	-1332(ra) # 80002070 <_ZN6ThreadD1Ev>
    800045ac:	00813083          	ld	ra,8(sp)
    800045b0:	00013403          	ld	s0,0(sp)
    800045b4:	01010113          	addi	sp,sp,16
    800045b8:	00008067          	ret

00000000800045bc <_ZN8ConsumerD0Ev>:
    800045bc:	fe010113          	addi	sp,sp,-32
    800045c0:	00113c23          	sd	ra,24(sp)
    800045c4:	00813823          	sd	s0,16(sp)
    800045c8:	00913423          	sd	s1,8(sp)
    800045cc:	02010413          	addi	s0,sp,32
    800045d0:	00050493          	mv	s1,a0
    800045d4:	00007797          	auipc	a5,0x7
    800045d8:	4a478793          	addi	a5,a5,1188 # 8000ba78 <_ZTV8Consumer+0x10>
    800045dc:	00f53023          	sd	a5,0(a0)
    800045e0:	ffffe097          	auipc	ra,0xffffe
    800045e4:	a90080e7          	jalr	-1392(ra) # 80002070 <_ZN6ThreadD1Ev>
    800045e8:	00048513          	mv	a0,s1
    800045ec:	ffffe097          	auipc	ra,0xffffe
    800045f0:	b44080e7          	jalr	-1212(ra) # 80002130 <_ZdlPv>
    800045f4:	01813083          	ld	ra,24(sp)
    800045f8:	01013403          	ld	s0,16(sp)
    800045fc:	00813483          	ld	s1,8(sp)
    80004600:	02010113          	addi	sp,sp,32
    80004604:	00008067          	ret

0000000080004608 <_ZN16ProducerKeyboradD1Ev>:
class ProducerKeyborad : public Thread {
    80004608:	ff010113          	addi	sp,sp,-16
    8000460c:	00113423          	sd	ra,8(sp)
    80004610:	00813023          	sd	s0,0(sp)
    80004614:	01010413          	addi	s0,sp,16
    80004618:	00007797          	auipc	a5,0x7
    8000461c:	41078793          	addi	a5,a5,1040 # 8000ba28 <_ZTV16ProducerKeyborad+0x10>
    80004620:	00f53023          	sd	a5,0(a0)
    80004624:	ffffe097          	auipc	ra,0xffffe
    80004628:	a4c080e7          	jalr	-1460(ra) # 80002070 <_ZN6ThreadD1Ev>
    8000462c:	00813083          	ld	ra,8(sp)
    80004630:	00013403          	ld	s0,0(sp)
    80004634:	01010113          	addi	sp,sp,16
    80004638:	00008067          	ret

000000008000463c <_ZN16ProducerKeyboradD0Ev>:
    8000463c:	fe010113          	addi	sp,sp,-32
    80004640:	00113c23          	sd	ra,24(sp)
    80004644:	00813823          	sd	s0,16(sp)
    80004648:	00913423          	sd	s1,8(sp)
    8000464c:	02010413          	addi	s0,sp,32
    80004650:	00050493          	mv	s1,a0
    80004654:	00007797          	auipc	a5,0x7
    80004658:	3d478793          	addi	a5,a5,980 # 8000ba28 <_ZTV16ProducerKeyborad+0x10>
    8000465c:	00f53023          	sd	a5,0(a0)
    80004660:	ffffe097          	auipc	ra,0xffffe
    80004664:	a10080e7          	jalr	-1520(ra) # 80002070 <_ZN6ThreadD1Ev>
    80004668:	00048513          	mv	a0,s1
    8000466c:	ffffe097          	auipc	ra,0xffffe
    80004670:	ac4080e7          	jalr	-1340(ra) # 80002130 <_ZdlPv>
    80004674:	01813083          	ld	ra,24(sp)
    80004678:	01013403          	ld	s0,16(sp)
    8000467c:	00813483          	ld	s1,8(sp)
    80004680:	02010113          	addi	sp,sp,32
    80004684:	00008067          	ret

0000000080004688 <_ZN8ProducerD1Ev>:
class Producer : public Thread {
    80004688:	ff010113          	addi	sp,sp,-16
    8000468c:	00113423          	sd	ra,8(sp)
    80004690:	00813023          	sd	s0,0(sp)
    80004694:	01010413          	addi	s0,sp,16
    80004698:	00007797          	auipc	a5,0x7
    8000469c:	3b878793          	addi	a5,a5,952 # 8000ba50 <_ZTV8Producer+0x10>
    800046a0:	00f53023          	sd	a5,0(a0)
    800046a4:	ffffe097          	auipc	ra,0xffffe
    800046a8:	9cc080e7          	jalr	-1588(ra) # 80002070 <_ZN6ThreadD1Ev>
    800046ac:	00813083          	ld	ra,8(sp)
    800046b0:	00013403          	ld	s0,0(sp)
    800046b4:	01010113          	addi	sp,sp,16
    800046b8:	00008067          	ret

00000000800046bc <_ZN8ProducerD0Ev>:
    800046bc:	fe010113          	addi	sp,sp,-32
    800046c0:	00113c23          	sd	ra,24(sp)
    800046c4:	00813823          	sd	s0,16(sp)
    800046c8:	00913423          	sd	s1,8(sp)
    800046cc:	02010413          	addi	s0,sp,32
    800046d0:	00050493          	mv	s1,a0
    800046d4:	00007797          	auipc	a5,0x7
    800046d8:	37c78793          	addi	a5,a5,892 # 8000ba50 <_ZTV8Producer+0x10>
    800046dc:	00f53023          	sd	a5,0(a0)
    800046e0:	ffffe097          	auipc	ra,0xffffe
    800046e4:	990080e7          	jalr	-1648(ra) # 80002070 <_ZN6ThreadD1Ev>
    800046e8:	00048513          	mv	a0,s1
    800046ec:	ffffe097          	auipc	ra,0xffffe
    800046f0:	a44080e7          	jalr	-1468(ra) # 80002130 <_ZdlPv>
    800046f4:	01813083          	ld	ra,24(sp)
    800046f8:	01013403          	ld	s0,16(sp)
    800046fc:	00813483          	ld	s1,8(sp)
    80004700:	02010113          	addi	sp,sp,32
    80004704:	00008067          	ret

0000000080004708 <_ZN16ProducerKeyborad3runEv>:
    void run() override {
    80004708:	fe010113          	addi	sp,sp,-32
    8000470c:	00113c23          	sd	ra,24(sp)
    80004710:	00813823          	sd	s0,16(sp)
    80004714:	00913423          	sd	s1,8(sp)
    80004718:	02010413          	addi	s0,sp,32
    8000471c:	00050493          	mv	s1,a0
        while ((key = getc()) != 0x1b) {
    80004720:	ffffd097          	auipc	ra,0xffffd
    80004724:	218080e7          	jalr	536(ra) # 80001938 <_Z4getcv>
    80004728:	0005059b          	sext.w	a1,a0
    8000472c:	01b00793          	li	a5,27
    80004730:	00f58c63          	beq	a1,a5,80004748 <_ZN16ProducerKeyborad3runEv+0x40>
            td->buffer->put(key);
    80004734:	0204b783          	ld	a5,32(s1)
    80004738:	0087b503          	ld	a0,8(a5)
    8000473c:	00001097          	auipc	ra,0x1
    80004740:	36c080e7          	jalr	876(ra) # 80005aa8 <_ZN9BufferCPP3putEi>
        while ((key = getc()) != 0x1b) {
    80004744:	fddff06f          	j	80004720 <_ZN16ProducerKeyborad3runEv+0x18>
        threadEnd = 1;
    80004748:	00100793          	li	a5,1
    8000474c:	00007717          	auipc	a4,0x7
    80004750:	72f72e23          	sw	a5,1852(a4) # 8000be88 <_ZL9threadEnd>
        td->buffer->put('!');
    80004754:	0204b783          	ld	a5,32(s1)
    80004758:	02100593          	li	a1,33
    8000475c:	0087b503          	ld	a0,8(a5)
    80004760:	00001097          	auipc	ra,0x1
    80004764:	348080e7          	jalr	840(ra) # 80005aa8 <_ZN9BufferCPP3putEi>
        td->sem->signal();
    80004768:	0204b783          	ld	a5,32(s1)
    8000476c:	0107b503          	ld	a0,16(a5)
    80004770:	ffffe097          	auipc	ra,0xffffe
    80004774:	c58080e7          	jalr	-936(ra) # 800023c8 <_ZN9Semaphore6signalEv>
    }
    80004778:	01813083          	ld	ra,24(sp)
    8000477c:	01013403          	ld	s0,16(sp)
    80004780:	00813483          	ld	s1,8(sp)
    80004784:	02010113          	addi	sp,sp,32
    80004788:	00008067          	ret

000000008000478c <_ZN8Producer3runEv>:
    void run() override {
    8000478c:	fe010113          	addi	sp,sp,-32
    80004790:	00113c23          	sd	ra,24(sp)
    80004794:	00813823          	sd	s0,16(sp)
    80004798:	00913423          	sd	s1,8(sp)
    8000479c:	01213023          	sd	s2,0(sp)
    800047a0:	02010413          	addi	s0,sp,32
    800047a4:	00050493          	mv	s1,a0
        int i = 0;
    800047a8:	00000913          	li	s2,0
        while (!threadEnd) {
    800047ac:	00007797          	auipc	a5,0x7
    800047b0:	6dc7a783          	lw	a5,1756(a5) # 8000be88 <_ZL9threadEnd>
    800047b4:	04079263          	bnez	a5,800047f8 <_ZN8Producer3runEv+0x6c>
            td->buffer->put(td->id + '0');
    800047b8:	0204b783          	ld	a5,32(s1)
    800047bc:	0007a583          	lw	a1,0(a5)
    800047c0:	0305859b          	addiw	a1,a1,48
    800047c4:	0087b503          	ld	a0,8(a5)
    800047c8:	00001097          	auipc	ra,0x1
    800047cc:	2e0080e7          	jalr	736(ra) # 80005aa8 <_ZN9BufferCPP3putEi>
            i++;
    800047d0:	0019071b          	addiw	a4,s2,1
    800047d4:	0007091b          	sext.w	s2,a4
            Thread::sleep((i + td->id) % 5);
    800047d8:	0204b783          	ld	a5,32(s1)
    800047dc:	0007a783          	lw	a5,0(a5)
    800047e0:	00e787bb          	addw	a5,a5,a4
    800047e4:	00500513          	li	a0,5
    800047e8:	02a7e53b          	remw	a0,a5,a0
    800047ec:	ffffe097          	auipc	ra,0xffffe
    800047f0:	af4080e7          	jalr	-1292(ra) # 800022e0 <_ZN6Thread5sleepEm>
        while (!threadEnd) {
    800047f4:	fb9ff06f          	j	800047ac <_ZN8Producer3runEv+0x20>
        td->sem->signal();
    800047f8:	0204b783          	ld	a5,32(s1)
    800047fc:	0107b503          	ld	a0,16(a5)
    80004800:	ffffe097          	auipc	ra,0xffffe
    80004804:	bc8080e7          	jalr	-1080(ra) # 800023c8 <_ZN9Semaphore6signalEv>
    }
    80004808:	01813083          	ld	ra,24(sp)
    8000480c:	01013403          	ld	s0,16(sp)
    80004810:	00813483          	ld	s1,8(sp)
    80004814:	00013903          	ld	s2,0(sp)
    80004818:	02010113          	addi	sp,sp,32
    8000481c:	00008067          	ret

0000000080004820 <_ZL9fibonaccim>:
static volatile bool finishedA = false;
static volatile bool finishedB = false;
static volatile bool finishedC = false;
static volatile bool finishedD = false;

static uint64 fibonacci(uint64 n) {
    80004820:	fe010113          	addi	sp,sp,-32
    80004824:	00113c23          	sd	ra,24(sp)
    80004828:	00813823          	sd	s0,16(sp)
    8000482c:	00913423          	sd	s1,8(sp)
    80004830:	01213023          	sd	s2,0(sp)
    80004834:	02010413          	addi	s0,sp,32
    80004838:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    8000483c:	00100793          	li	a5,1
    80004840:	02a7f863          	bgeu	a5,a0,80004870 <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { thread_dispatch(); }
    80004844:	00a00793          	li	a5,10
    80004848:	02f577b3          	remu	a5,a0,a5
    8000484c:	02078e63          	beqz	a5,80004888 <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    80004850:	fff48513          	addi	a0,s1,-1
    80004854:	00000097          	auipc	ra,0x0
    80004858:	fcc080e7          	jalr	-52(ra) # 80004820 <_ZL9fibonaccim>
    8000485c:	00050913          	mv	s2,a0
    80004860:	ffe48513          	addi	a0,s1,-2
    80004864:	00000097          	auipc	ra,0x0
    80004868:	fbc080e7          	jalr	-68(ra) # 80004820 <_ZL9fibonaccim>
    8000486c:	00a90533          	add	a0,s2,a0
}
    80004870:	01813083          	ld	ra,24(sp)
    80004874:	01013403          	ld	s0,16(sp)
    80004878:	00813483          	ld	s1,8(sp)
    8000487c:	00013903          	ld	s2,0(sp)
    80004880:	02010113          	addi	sp,sp,32
    80004884:	00008067          	ret
    if (n % 10 == 0) { thread_dispatch(); }
    80004888:	ffffd097          	auipc	ra,0xffffd
    8000488c:	e9c080e7          	jalr	-356(ra) # 80001724 <_Z15thread_dispatchv>
    80004890:	fc1ff06f          	j	80004850 <_ZL9fibonaccim+0x30>

0000000080004894 <_ZL11workerBodyDPv>:
    printString("A finished!\n");
    finishedC = true;
    thread_dispatch();
}

static void workerBodyD(void* arg) {
    80004894:	fe010113          	addi	sp,sp,-32
    80004898:	00113c23          	sd	ra,24(sp)
    8000489c:	00813823          	sd	s0,16(sp)
    800048a0:	00913423          	sd	s1,8(sp)
    800048a4:	01213023          	sd	s2,0(sp)
    800048a8:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    800048ac:	00a00493          	li	s1,10
    800048b0:	0400006f          	j	800048f0 <_ZL11workerBodyDPv+0x5c>
    for (; i < 13; i++) {
        printString("D: i="); printInt(i); printString("\n");
    800048b4:	00005517          	auipc	a0,0x5
    800048b8:	9c450513          	addi	a0,a0,-1596 # 80009278 <CONSOLE_STATUS+0x268>
    800048bc:	00001097          	auipc	ra,0x1
    800048c0:	dc8080e7          	jalr	-568(ra) # 80005684 <_Z11printStringPKc>
    800048c4:	00000613          	li	a2,0
    800048c8:	00a00593          	li	a1,10
    800048cc:	00048513          	mv	a0,s1
    800048d0:	00001097          	auipc	ra,0x1
    800048d4:	f64080e7          	jalr	-156(ra) # 80005834 <_Z8printIntiii>
    800048d8:	00005517          	auipc	a0,0x5
    800048dc:	b9050513          	addi	a0,a0,-1136 # 80009468 <CONSOLE_STATUS+0x458>
    800048e0:	00001097          	auipc	ra,0x1
    800048e4:	da4080e7          	jalr	-604(ra) # 80005684 <_Z11printStringPKc>
    for (; i < 13; i++) {
    800048e8:	0014849b          	addiw	s1,s1,1
    800048ec:	0ff4f493          	andi	s1,s1,255
    800048f0:	00c00793          	li	a5,12
    800048f4:	fc97f0e3          	bgeu	a5,s1,800048b4 <_ZL11workerBodyDPv+0x20>
    }

    printString("D: dispatch\n");
    800048f8:	00005517          	auipc	a0,0x5
    800048fc:	98850513          	addi	a0,a0,-1656 # 80009280 <CONSOLE_STATUS+0x270>
    80004900:	00001097          	auipc	ra,0x1
    80004904:	d84080e7          	jalr	-636(ra) # 80005684 <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    80004908:	00500313          	li	t1,5
    thread_dispatch();
    8000490c:	ffffd097          	auipc	ra,0xffffd
    80004910:	e18080e7          	jalr	-488(ra) # 80001724 <_Z15thread_dispatchv>

    uint64 result = fibonacci(16);
    80004914:	01000513          	li	a0,16
    80004918:	00000097          	auipc	ra,0x0
    8000491c:	f08080e7          	jalr	-248(ra) # 80004820 <_ZL9fibonaccim>
    80004920:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    80004924:	00005517          	auipc	a0,0x5
    80004928:	96c50513          	addi	a0,a0,-1684 # 80009290 <CONSOLE_STATUS+0x280>
    8000492c:	00001097          	auipc	ra,0x1
    80004930:	d58080e7          	jalr	-680(ra) # 80005684 <_Z11printStringPKc>
    80004934:	00000613          	li	a2,0
    80004938:	00a00593          	li	a1,10
    8000493c:	0009051b          	sext.w	a0,s2
    80004940:	00001097          	auipc	ra,0x1
    80004944:	ef4080e7          	jalr	-268(ra) # 80005834 <_Z8printIntiii>
    80004948:	00005517          	auipc	a0,0x5
    8000494c:	b2050513          	addi	a0,a0,-1248 # 80009468 <CONSOLE_STATUS+0x458>
    80004950:	00001097          	auipc	ra,0x1
    80004954:	d34080e7          	jalr	-716(ra) # 80005684 <_Z11printStringPKc>
    80004958:	0400006f          	j	80004998 <_ZL11workerBodyDPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    8000495c:	00005517          	auipc	a0,0x5
    80004960:	91c50513          	addi	a0,a0,-1764 # 80009278 <CONSOLE_STATUS+0x268>
    80004964:	00001097          	auipc	ra,0x1
    80004968:	d20080e7          	jalr	-736(ra) # 80005684 <_Z11printStringPKc>
    8000496c:	00000613          	li	a2,0
    80004970:	00a00593          	li	a1,10
    80004974:	00048513          	mv	a0,s1
    80004978:	00001097          	auipc	ra,0x1
    8000497c:	ebc080e7          	jalr	-324(ra) # 80005834 <_Z8printIntiii>
    80004980:	00005517          	auipc	a0,0x5
    80004984:	ae850513          	addi	a0,a0,-1304 # 80009468 <CONSOLE_STATUS+0x458>
    80004988:	00001097          	auipc	ra,0x1
    8000498c:	cfc080e7          	jalr	-772(ra) # 80005684 <_Z11printStringPKc>
    for (; i < 16; i++) {
    80004990:	0014849b          	addiw	s1,s1,1
    80004994:	0ff4f493          	andi	s1,s1,255
    80004998:	00f00793          	li	a5,15
    8000499c:	fc97f0e3          	bgeu	a5,s1,8000495c <_ZL11workerBodyDPv+0xc8>
    }

    printString("D finished!\n");
    800049a0:	00005517          	auipc	a0,0x5
    800049a4:	90050513          	addi	a0,a0,-1792 # 800092a0 <CONSOLE_STATUS+0x290>
    800049a8:	00001097          	auipc	ra,0x1
    800049ac:	cdc080e7          	jalr	-804(ra) # 80005684 <_Z11printStringPKc>
    finishedD = true;
    800049b0:	00100793          	li	a5,1
    800049b4:	00007717          	auipc	a4,0x7
    800049b8:	4ef70223          	sb	a5,1252(a4) # 8000be98 <_ZL9finishedD>
    thread_dispatch();
    800049bc:	ffffd097          	auipc	ra,0xffffd
    800049c0:	d68080e7          	jalr	-664(ra) # 80001724 <_Z15thread_dispatchv>
}
    800049c4:	01813083          	ld	ra,24(sp)
    800049c8:	01013403          	ld	s0,16(sp)
    800049cc:	00813483          	ld	s1,8(sp)
    800049d0:	00013903          	ld	s2,0(sp)
    800049d4:	02010113          	addi	sp,sp,32
    800049d8:	00008067          	ret

00000000800049dc <_ZL11workerBodyCPv>:
static void workerBodyC(void* arg) {
    800049dc:	fe010113          	addi	sp,sp,-32
    800049e0:	00113c23          	sd	ra,24(sp)
    800049e4:	00813823          	sd	s0,16(sp)
    800049e8:	00913423          	sd	s1,8(sp)
    800049ec:	01213023          	sd	s2,0(sp)
    800049f0:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    800049f4:	00000493          	li	s1,0
    800049f8:	0400006f          	j	80004a38 <_ZL11workerBodyCPv+0x5c>
        printString("C: i="); printInt(i); printString("\n");
    800049fc:	00005517          	auipc	a0,0x5
    80004a00:	84c50513          	addi	a0,a0,-1972 # 80009248 <CONSOLE_STATUS+0x238>
    80004a04:	00001097          	auipc	ra,0x1
    80004a08:	c80080e7          	jalr	-896(ra) # 80005684 <_Z11printStringPKc>
    80004a0c:	00000613          	li	a2,0
    80004a10:	00a00593          	li	a1,10
    80004a14:	00048513          	mv	a0,s1
    80004a18:	00001097          	auipc	ra,0x1
    80004a1c:	e1c080e7          	jalr	-484(ra) # 80005834 <_Z8printIntiii>
    80004a20:	00005517          	auipc	a0,0x5
    80004a24:	a4850513          	addi	a0,a0,-1464 # 80009468 <CONSOLE_STATUS+0x458>
    80004a28:	00001097          	auipc	ra,0x1
    80004a2c:	c5c080e7          	jalr	-932(ra) # 80005684 <_Z11printStringPKc>
    for (; i < 3; i++) {
    80004a30:	0014849b          	addiw	s1,s1,1
    80004a34:	0ff4f493          	andi	s1,s1,255
    80004a38:	00200793          	li	a5,2
    80004a3c:	fc97f0e3          	bgeu	a5,s1,800049fc <_ZL11workerBodyCPv+0x20>
    printString("C: dispatch\n");
    80004a40:	00005517          	auipc	a0,0x5
    80004a44:	81050513          	addi	a0,a0,-2032 # 80009250 <CONSOLE_STATUS+0x240>
    80004a48:	00001097          	auipc	ra,0x1
    80004a4c:	c3c080e7          	jalr	-964(ra) # 80005684 <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    80004a50:	00700313          	li	t1,7
    thread_dispatch();
    80004a54:	ffffd097          	auipc	ra,0xffffd
    80004a58:	cd0080e7          	jalr	-816(ra) # 80001724 <_Z15thread_dispatchv>
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    80004a5c:	00030913          	mv	s2,t1
    printString("C: t1="); printInt(t1); printString("\n");
    80004a60:	00005517          	auipc	a0,0x5
    80004a64:	80050513          	addi	a0,a0,-2048 # 80009260 <CONSOLE_STATUS+0x250>
    80004a68:	00001097          	auipc	ra,0x1
    80004a6c:	c1c080e7          	jalr	-996(ra) # 80005684 <_Z11printStringPKc>
    80004a70:	00000613          	li	a2,0
    80004a74:	00a00593          	li	a1,10
    80004a78:	0009051b          	sext.w	a0,s2
    80004a7c:	00001097          	auipc	ra,0x1
    80004a80:	db8080e7          	jalr	-584(ra) # 80005834 <_Z8printIntiii>
    80004a84:	00005517          	auipc	a0,0x5
    80004a88:	9e450513          	addi	a0,a0,-1564 # 80009468 <CONSOLE_STATUS+0x458>
    80004a8c:	00001097          	auipc	ra,0x1
    80004a90:	bf8080e7          	jalr	-1032(ra) # 80005684 <_Z11printStringPKc>
    uint64 result = fibonacci(12);
    80004a94:	00c00513          	li	a0,12
    80004a98:	00000097          	auipc	ra,0x0
    80004a9c:	d88080e7          	jalr	-632(ra) # 80004820 <_ZL9fibonaccim>
    80004aa0:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    80004aa4:	00004517          	auipc	a0,0x4
    80004aa8:	7c450513          	addi	a0,a0,1988 # 80009268 <CONSOLE_STATUS+0x258>
    80004aac:	00001097          	auipc	ra,0x1
    80004ab0:	bd8080e7          	jalr	-1064(ra) # 80005684 <_Z11printStringPKc>
    80004ab4:	00000613          	li	a2,0
    80004ab8:	00a00593          	li	a1,10
    80004abc:	0009051b          	sext.w	a0,s2
    80004ac0:	00001097          	auipc	ra,0x1
    80004ac4:	d74080e7          	jalr	-652(ra) # 80005834 <_Z8printIntiii>
    80004ac8:	00005517          	auipc	a0,0x5
    80004acc:	9a050513          	addi	a0,a0,-1632 # 80009468 <CONSOLE_STATUS+0x458>
    80004ad0:	00001097          	auipc	ra,0x1
    80004ad4:	bb4080e7          	jalr	-1100(ra) # 80005684 <_Z11printStringPKc>
    80004ad8:	0400006f          	j	80004b18 <_ZL11workerBodyCPv+0x13c>
        printString("C: i="); printInt(i); printString("\n");
    80004adc:	00004517          	auipc	a0,0x4
    80004ae0:	76c50513          	addi	a0,a0,1900 # 80009248 <CONSOLE_STATUS+0x238>
    80004ae4:	00001097          	auipc	ra,0x1
    80004ae8:	ba0080e7          	jalr	-1120(ra) # 80005684 <_Z11printStringPKc>
    80004aec:	00000613          	li	a2,0
    80004af0:	00a00593          	li	a1,10
    80004af4:	00048513          	mv	a0,s1
    80004af8:	00001097          	auipc	ra,0x1
    80004afc:	d3c080e7          	jalr	-708(ra) # 80005834 <_Z8printIntiii>
    80004b00:	00005517          	auipc	a0,0x5
    80004b04:	96850513          	addi	a0,a0,-1688 # 80009468 <CONSOLE_STATUS+0x458>
    80004b08:	00001097          	auipc	ra,0x1
    80004b0c:	b7c080e7          	jalr	-1156(ra) # 80005684 <_Z11printStringPKc>
    for (; i < 6; i++) {
    80004b10:	0014849b          	addiw	s1,s1,1
    80004b14:	0ff4f493          	andi	s1,s1,255
    80004b18:	00500793          	li	a5,5
    80004b1c:	fc97f0e3          	bgeu	a5,s1,80004adc <_ZL11workerBodyCPv+0x100>
    printString("A finished!\n");
    80004b20:	00004517          	auipc	a0,0x4
    80004b24:	70050513          	addi	a0,a0,1792 # 80009220 <CONSOLE_STATUS+0x210>
    80004b28:	00001097          	auipc	ra,0x1
    80004b2c:	b5c080e7          	jalr	-1188(ra) # 80005684 <_Z11printStringPKc>
    finishedC = true;
    80004b30:	00100793          	li	a5,1
    80004b34:	00007717          	auipc	a4,0x7
    80004b38:	36f702a3          	sb	a5,869(a4) # 8000be99 <_ZL9finishedC>
    thread_dispatch();
    80004b3c:	ffffd097          	auipc	ra,0xffffd
    80004b40:	be8080e7          	jalr	-1048(ra) # 80001724 <_Z15thread_dispatchv>
}
    80004b44:	01813083          	ld	ra,24(sp)
    80004b48:	01013403          	ld	s0,16(sp)
    80004b4c:	00813483          	ld	s1,8(sp)
    80004b50:	00013903          	ld	s2,0(sp)
    80004b54:	02010113          	addi	sp,sp,32
    80004b58:	00008067          	ret

0000000080004b5c <_ZL11workerBodyBPv>:
static void workerBodyB(void* arg) {
    80004b5c:	fe010113          	addi	sp,sp,-32
    80004b60:	00113c23          	sd	ra,24(sp)
    80004b64:	00813823          	sd	s0,16(sp)
    80004b68:	00913423          	sd	s1,8(sp)
    80004b6c:	01213023          	sd	s2,0(sp)
    80004b70:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++) {
    80004b74:	00000913          	li	s2,0
    80004b78:	0380006f          	j	80004bb0 <_ZL11workerBodyBPv+0x54>
            thread_dispatch();
    80004b7c:	ffffd097          	auipc	ra,0xffffd
    80004b80:	ba8080e7          	jalr	-1112(ra) # 80001724 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    80004b84:	00148493          	addi	s1,s1,1
    80004b88:	000027b7          	lui	a5,0x2
    80004b8c:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80004b90:	0097ee63          	bltu	a5,s1,80004bac <_ZL11workerBodyBPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80004b94:	00000713          	li	a4,0
    80004b98:	000077b7          	lui	a5,0x7
    80004b9c:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80004ba0:	fce7eee3          	bltu	a5,a4,80004b7c <_ZL11workerBodyBPv+0x20>
    80004ba4:	00170713          	addi	a4,a4,1
    80004ba8:	ff1ff06f          	j	80004b98 <_ZL11workerBodyBPv+0x3c>
    for (uint64 i = 0; i < 16; i++) {
    80004bac:	00190913          	addi	s2,s2,1
    80004bb0:	00f00793          	li	a5,15
    80004bb4:	0527e063          	bltu	a5,s2,80004bf4 <_ZL11workerBodyBPv+0x98>
        printString("B: i="); printInt(i); printString("\n");
    80004bb8:	00004517          	auipc	a0,0x4
    80004bbc:	67850513          	addi	a0,a0,1656 # 80009230 <CONSOLE_STATUS+0x220>
    80004bc0:	00001097          	auipc	ra,0x1
    80004bc4:	ac4080e7          	jalr	-1340(ra) # 80005684 <_Z11printStringPKc>
    80004bc8:	00000613          	li	a2,0
    80004bcc:	00a00593          	li	a1,10
    80004bd0:	0009051b          	sext.w	a0,s2
    80004bd4:	00001097          	auipc	ra,0x1
    80004bd8:	c60080e7          	jalr	-928(ra) # 80005834 <_Z8printIntiii>
    80004bdc:	00005517          	auipc	a0,0x5
    80004be0:	88c50513          	addi	a0,a0,-1908 # 80009468 <CONSOLE_STATUS+0x458>
    80004be4:	00001097          	auipc	ra,0x1
    80004be8:	aa0080e7          	jalr	-1376(ra) # 80005684 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80004bec:	00000493          	li	s1,0
    80004bf0:	f99ff06f          	j	80004b88 <_ZL11workerBodyBPv+0x2c>
    printString("B finished!\n");
    80004bf4:	00004517          	auipc	a0,0x4
    80004bf8:	64450513          	addi	a0,a0,1604 # 80009238 <CONSOLE_STATUS+0x228>
    80004bfc:	00001097          	auipc	ra,0x1
    80004c00:	a88080e7          	jalr	-1400(ra) # 80005684 <_Z11printStringPKc>
    finishedB = true;
    80004c04:	00100793          	li	a5,1
    80004c08:	00007717          	auipc	a4,0x7
    80004c0c:	28f70923          	sb	a5,658(a4) # 8000be9a <_ZL9finishedB>
    thread_dispatch();
    80004c10:	ffffd097          	auipc	ra,0xffffd
    80004c14:	b14080e7          	jalr	-1260(ra) # 80001724 <_Z15thread_dispatchv>
}
    80004c18:	01813083          	ld	ra,24(sp)
    80004c1c:	01013403          	ld	s0,16(sp)
    80004c20:	00813483          	ld	s1,8(sp)
    80004c24:	00013903          	ld	s2,0(sp)
    80004c28:	02010113          	addi	sp,sp,32
    80004c2c:	00008067          	ret

0000000080004c30 <_ZL11workerBodyAPv>:
static void workerBodyA(void* arg) {
    80004c30:	fe010113          	addi	sp,sp,-32
    80004c34:	00113c23          	sd	ra,24(sp)
    80004c38:	00813823          	sd	s0,16(sp)
    80004c3c:	00913423          	sd	s1,8(sp)
    80004c40:	01213023          	sd	s2,0(sp)
    80004c44:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++) {
    80004c48:	00000913          	li	s2,0
    80004c4c:	0380006f          	j	80004c84 <_ZL11workerBodyAPv+0x54>
            thread_dispatch();
    80004c50:	ffffd097          	auipc	ra,0xffffd
    80004c54:	ad4080e7          	jalr	-1324(ra) # 80001724 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    80004c58:	00148493          	addi	s1,s1,1
    80004c5c:	000027b7          	lui	a5,0x2
    80004c60:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80004c64:	0097ee63          	bltu	a5,s1,80004c80 <_ZL11workerBodyAPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80004c68:	00000713          	li	a4,0
    80004c6c:	000077b7          	lui	a5,0x7
    80004c70:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80004c74:	fce7eee3          	bltu	a5,a4,80004c50 <_ZL11workerBodyAPv+0x20>
    80004c78:	00170713          	addi	a4,a4,1
    80004c7c:	ff1ff06f          	j	80004c6c <_ZL11workerBodyAPv+0x3c>
    for (uint64 i = 0; i < 10; i++) {
    80004c80:	00190913          	addi	s2,s2,1
    80004c84:	00900793          	li	a5,9
    80004c88:	0527e063          	bltu	a5,s2,80004cc8 <_ZL11workerBodyAPv+0x98>
        printString("A: i="); printInt(i); printString("\n");
    80004c8c:	00004517          	auipc	a0,0x4
    80004c90:	58c50513          	addi	a0,a0,1420 # 80009218 <CONSOLE_STATUS+0x208>
    80004c94:	00001097          	auipc	ra,0x1
    80004c98:	9f0080e7          	jalr	-1552(ra) # 80005684 <_Z11printStringPKc>
    80004c9c:	00000613          	li	a2,0
    80004ca0:	00a00593          	li	a1,10
    80004ca4:	0009051b          	sext.w	a0,s2
    80004ca8:	00001097          	auipc	ra,0x1
    80004cac:	b8c080e7          	jalr	-1140(ra) # 80005834 <_Z8printIntiii>
    80004cb0:	00004517          	auipc	a0,0x4
    80004cb4:	7b850513          	addi	a0,a0,1976 # 80009468 <CONSOLE_STATUS+0x458>
    80004cb8:	00001097          	auipc	ra,0x1
    80004cbc:	9cc080e7          	jalr	-1588(ra) # 80005684 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80004cc0:	00000493          	li	s1,0
    80004cc4:	f99ff06f          	j	80004c5c <_ZL11workerBodyAPv+0x2c>
    printString("A finished!\n");
    80004cc8:	00004517          	auipc	a0,0x4
    80004ccc:	55850513          	addi	a0,a0,1368 # 80009220 <CONSOLE_STATUS+0x210>
    80004cd0:	00001097          	auipc	ra,0x1
    80004cd4:	9b4080e7          	jalr	-1612(ra) # 80005684 <_Z11printStringPKc>
    finishedA = true;
    80004cd8:	00100793          	li	a5,1
    80004cdc:	00007717          	auipc	a4,0x7
    80004ce0:	1af70fa3          	sb	a5,447(a4) # 8000be9b <_ZL9finishedA>
}
    80004ce4:	01813083          	ld	ra,24(sp)
    80004ce8:	01013403          	ld	s0,16(sp)
    80004cec:	00813483          	ld	s1,8(sp)
    80004cf0:	00013903          	ld	s2,0(sp)
    80004cf4:	02010113          	addi	sp,sp,32
    80004cf8:	00008067          	ret

0000000080004cfc <_Z18Threads_C_API_testv>:


void Threads_C_API_test() {
    80004cfc:	fd010113          	addi	sp,sp,-48
    80004d00:	02113423          	sd	ra,40(sp)
    80004d04:	02813023          	sd	s0,32(sp)
    80004d08:	03010413          	addi	s0,sp,48
    thread_t threads[4];
    thread_create(&threads[0], workerBodyA, nullptr);
    80004d0c:	00000613          	li	a2,0
    80004d10:	00000597          	auipc	a1,0x0
    80004d14:	f2058593          	addi	a1,a1,-224 # 80004c30 <_ZL11workerBodyAPv>
    80004d18:	fd040513          	addi	a0,s0,-48
    80004d1c:	ffffd097          	auipc	ra,0xffffd
    80004d20:	950080e7          	jalr	-1712(ra) # 8000166c <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadA created\n");
    80004d24:	00004517          	auipc	a0,0x4
    80004d28:	58c50513          	addi	a0,a0,1420 # 800092b0 <CONSOLE_STATUS+0x2a0>
    80004d2c:	00001097          	auipc	ra,0x1
    80004d30:	958080e7          	jalr	-1704(ra) # 80005684 <_Z11printStringPKc>

    thread_create(&threads[1], workerBodyB, nullptr);
    80004d34:	00000613          	li	a2,0
    80004d38:	00000597          	auipc	a1,0x0
    80004d3c:	e2458593          	addi	a1,a1,-476 # 80004b5c <_ZL11workerBodyBPv>
    80004d40:	fd840513          	addi	a0,s0,-40
    80004d44:	ffffd097          	auipc	ra,0xffffd
    80004d48:	928080e7          	jalr	-1752(ra) # 8000166c <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadB created\n");
    80004d4c:	00004517          	auipc	a0,0x4
    80004d50:	57c50513          	addi	a0,a0,1404 # 800092c8 <CONSOLE_STATUS+0x2b8>
    80004d54:	00001097          	auipc	ra,0x1
    80004d58:	930080e7          	jalr	-1744(ra) # 80005684 <_Z11printStringPKc>

    thread_create(&threads[2], workerBodyC, nullptr);
    80004d5c:	00000613          	li	a2,0
    80004d60:	00000597          	auipc	a1,0x0
    80004d64:	c7c58593          	addi	a1,a1,-900 # 800049dc <_ZL11workerBodyCPv>
    80004d68:	fe040513          	addi	a0,s0,-32
    80004d6c:	ffffd097          	auipc	ra,0xffffd
    80004d70:	900080e7          	jalr	-1792(ra) # 8000166c <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadC created\n");
    80004d74:	00004517          	auipc	a0,0x4
    80004d78:	56c50513          	addi	a0,a0,1388 # 800092e0 <CONSOLE_STATUS+0x2d0>
    80004d7c:	00001097          	auipc	ra,0x1
    80004d80:	908080e7          	jalr	-1784(ra) # 80005684 <_Z11printStringPKc>

    thread_create(&threads[3], workerBodyD, nullptr);
    80004d84:	00000613          	li	a2,0
    80004d88:	00000597          	auipc	a1,0x0
    80004d8c:	b0c58593          	addi	a1,a1,-1268 # 80004894 <_ZL11workerBodyDPv>
    80004d90:	fe840513          	addi	a0,s0,-24
    80004d94:	ffffd097          	auipc	ra,0xffffd
    80004d98:	8d8080e7          	jalr	-1832(ra) # 8000166c <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadD created\n");
    80004d9c:	00004517          	auipc	a0,0x4
    80004da0:	55c50513          	addi	a0,a0,1372 # 800092f8 <CONSOLE_STATUS+0x2e8>
    80004da4:	00001097          	auipc	ra,0x1
    80004da8:	8e0080e7          	jalr	-1824(ra) # 80005684 <_Z11printStringPKc>
    80004dac:	00c0006f          	j	80004db8 <_Z18Threads_C_API_testv+0xbc>

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        thread_dispatch();
    80004db0:	ffffd097          	auipc	ra,0xffffd
    80004db4:	974080e7          	jalr	-1676(ra) # 80001724 <_Z15thread_dispatchv>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    80004db8:	00007797          	auipc	a5,0x7
    80004dbc:	0e37c783          	lbu	a5,227(a5) # 8000be9b <_ZL9finishedA>
    80004dc0:	fe0788e3          	beqz	a5,80004db0 <_Z18Threads_C_API_testv+0xb4>
    80004dc4:	00007797          	auipc	a5,0x7
    80004dc8:	0d67c783          	lbu	a5,214(a5) # 8000be9a <_ZL9finishedB>
    80004dcc:	fe0782e3          	beqz	a5,80004db0 <_Z18Threads_C_API_testv+0xb4>
    80004dd0:	00007797          	auipc	a5,0x7
    80004dd4:	0c97c783          	lbu	a5,201(a5) # 8000be99 <_ZL9finishedC>
    80004dd8:	fc078ce3          	beqz	a5,80004db0 <_Z18Threads_C_API_testv+0xb4>
    80004ddc:	00007797          	auipc	a5,0x7
    80004de0:	0bc7c783          	lbu	a5,188(a5) # 8000be98 <_ZL9finishedD>
    80004de4:	fc0786e3          	beqz	a5,80004db0 <_Z18Threads_C_API_testv+0xb4>
    }

}
    80004de8:	02813083          	ld	ra,40(sp)
    80004dec:	02013403          	ld	s0,32(sp)
    80004df0:	03010113          	addi	sp,sp,48
    80004df4:	00008067          	ret

0000000080004df8 <_ZN16ProducerKeyboard16producerKeyboardEPv>:
    void run() override {
        producerKeyboard(td);
    }
};

void ProducerKeyboard::producerKeyboard(void *arg) {
    80004df8:	fd010113          	addi	sp,sp,-48
    80004dfc:	02113423          	sd	ra,40(sp)
    80004e00:	02813023          	sd	s0,32(sp)
    80004e04:	00913c23          	sd	s1,24(sp)
    80004e08:	01213823          	sd	s2,16(sp)
    80004e0c:	01313423          	sd	s3,8(sp)
    80004e10:	03010413          	addi	s0,sp,48
    80004e14:	00050993          	mv	s3,a0
    80004e18:	00058493          	mv	s1,a1
    struct thread_data *data = (struct thread_data *) arg;

    int key;
    int i = 0;
    80004e1c:	00000913          	li	s2,0
    80004e20:	00c0006f          	j	80004e2c <_ZN16ProducerKeyboard16producerKeyboardEPv+0x34>
    while ((key = getc()) != 0x1b) {
        data->buffer->put(key);
        i++;

        if (i % (10 * data->id) == 0) {
            Thread::dispatch();
    80004e24:	ffffd097          	auipc	ra,0xffffd
    80004e28:	494080e7          	jalr	1172(ra) # 800022b8 <_ZN6Thread8dispatchEv>
    while ((key = getc()) != 0x1b) {
    80004e2c:	ffffd097          	auipc	ra,0xffffd
    80004e30:	b0c080e7          	jalr	-1268(ra) # 80001938 <_Z4getcv>
    80004e34:	0005059b          	sext.w	a1,a0
    80004e38:	01b00793          	li	a5,27
    80004e3c:	02f58a63          	beq	a1,a5,80004e70 <_ZN16ProducerKeyboard16producerKeyboardEPv+0x78>
        data->buffer->put(key);
    80004e40:	0084b503          	ld	a0,8(s1)
    80004e44:	00001097          	auipc	ra,0x1
    80004e48:	c64080e7          	jalr	-924(ra) # 80005aa8 <_ZN9BufferCPP3putEi>
        i++;
    80004e4c:	0019071b          	addiw	a4,s2,1
    80004e50:	0007091b          	sext.w	s2,a4
        if (i % (10 * data->id) == 0) {
    80004e54:	0004a683          	lw	a3,0(s1)
    80004e58:	0026979b          	slliw	a5,a3,0x2
    80004e5c:	00d787bb          	addw	a5,a5,a3
    80004e60:	0017979b          	slliw	a5,a5,0x1
    80004e64:	02f767bb          	remw	a5,a4,a5
    80004e68:	fc0792e3          	bnez	a5,80004e2c <_ZN16ProducerKeyboard16producerKeyboardEPv+0x34>
    80004e6c:	fb9ff06f          	j	80004e24 <_ZN16ProducerKeyboard16producerKeyboardEPv+0x2c>
        }
    }

    threadEnd = 1;
    80004e70:	00100793          	li	a5,1
    80004e74:	00007717          	auipc	a4,0x7
    80004e78:	02f72623          	sw	a5,44(a4) # 8000bea0 <_ZL9threadEnd>
    td->buffer->put('!');
    80004e7c:	0209b783          	ld	a5,32(s3)
    80004e80:	02100593          	li	a1,33
    80004e84:	0087b503          	ld	a0,8(a5)
    80004e88:	00001097          	auipc	ra,0x1
    80004e8c:	c20080e7          	jalr	-992(ra) # 80005aa8 <_ZN9BufferCPP3putEi>

    data->wait->signal();
    80004e90:	0104b503          	ld	a0,16(s1)
    80004e94:	ffffd097          	auipc	ra,0xffffd
    80004e98:	534080e7          	jalr	1332(ra) # 800023c8 <_ZN9Semaphore6signalEv>
}
    80004e9c:	02813083          	ld	ra,40(sp)
    80004ea0:	02013403          	ld	s0,32(sp)
    80004ea4:	01813483          	ld	s1,24(sp)
    80004ea8:	01013903          	ld	s2,16(sp)
    80004eac:	00813983          	ld	s3,8(sp)
    80004eb0:	03010113          	addi	sp,sp,48
    80004eb4:	00008067          	ret

0000000080004eb8 <_ZN12ProducerSync8producerEPv>:
    void run() override {
        producer(td);
    }
};

void ProducerSync::producer(void *arg) {
    80004eb8:	fe010113          	addi	sp,sp,-32
    80004ebc:	00113c23          	sd	ra,24(sp)
    80004ec0:	00813823          	sd	s0,16(sp)
    80004ec4:	00913423          	sd	s1,8(sp)
    80004ec8:	01213023          	sd	s2,0(sp)
    80004ecc:	02010413          	addi	s0,sp,32
    80004ed0:	00058493          	mv	s1,a1
    struct thread_data *data = (struct thread_data *) arg;

    int i = 0;
    80004ed4:	00000913          	li	s2,0
    80004ed8:	00c0006f          	j	80004ee4 <_ZN12ProducerSync8producerEPv+0x2c>
    while (!threadEnd) {
        data->buffer->put(data->id + '0');
        i++;

        if (i % (10 * data->id) == 0) {
            Thread::dispatch();
    80004edc:	ffffd097          	auipc	ra,0xffffd
    80004ee0:	3dc080e7          	jalr	988(ra) # 800022b8 <_ZN6Thread8dispatchEv>
    while (!threadEnd) {
    80004ee4:	00007797          	auipc	a5,0x7
    80004ee8:	fbc7a783          	lw	a5,-68(a5) # 8000bea0 <_ZL9threadEnd>
    80004eec:	02079e63          	bnez	a5,80004f28 <_ZN12ProducerSync8producerEPv+0x70>
        data->buffer->put(data->id + '0');
    80004ef0:	0004a583          	lw	a1,0(s1)
    80004ef4:	0305859b          	addiw	a1,a1,48
    80004ef8:	0084b503          	ld	a0,8(s1)
    80004efc:	00001097          	auipc	ra,0x1
    80004f00:	bac080e7          	jalr	-1108(ra) # 80005aa8 <_ZN9BufferCPP3putEi>
        i++;
    80004f04:	0019071b          	addiw	a4,s2,1
    80004f08:	0007091b          	sext.w	s2,a4
        if (i % (10 * data->id) == 0) {
    80004f0c:	0004a683          	lw	a3,0(s1)
    80004f10:	0026979b          	slliw	a5,a3,0x2
    80004f14:	00d787bb          	addw	a5,a5,a3
    80004f18:	0017979b          	slliw	a5,a5,0x1
    80004f1c:	02f767bb          	remw	a5,a4,a5
    80004f20:	fc0792e3          	bnez	a5,80004ee4 <_ZN12ProducerSync8producerEPv+0x2c>
    80004f24:	fb9ff06f          	j	80004edc <_ZN12ProducerSync8producerEPv+0x24>
        }
    }

    data->wait->signal();
    80004f28:	0104b503          	ld	a0,16(s1)
    80004f2c:	ffffd097          	auipc	ra,0xffffd
    80004f30:	49c080e7          	jalr	1180(ra) # 800023c8 <_ZN9Semaphore6signalEv>
}
    80004f34:	01813083          	ld	ra,24(sp)
    80004f38:	01013403          	ld	s0,16(sp)
    80004f3c:	00813483          	ld	s1,8(sp)
    80004f40:	00013903          	ld	s2,0(sp)
    80004f44:	02010113          	addi	sp,sp,32
    80004f48:	00008067          	ret

0000000080004f4c <_ZN12ConsumerSync8consumerEPv>:
    void run() override {
        consumer(td);
    }
};

void ConsumerSync::consumer(void *arg) {
    80004f4c:	fd010113          	addi	sp,sp,-48
    80004f50:	02113423          	sd	ra,40(sp)
    80004f54:	02813023          	sd	s0,32(sp)
    80004f58:	00913c23          	sd	s1,24(sp)
    80004f5c:	01213823          	sd	s2,16(sp)
    80004f60:	01313423          	sd	s3,8(sp)
    80004f64:	01413023          	sd	s4,0(sp)
    80004f68:	03010413          	addi	s0,sp,48
    80004f6c:	00050993          	mv	s3,a0
    80004f70:	00058913          	mv	s2,a1
    struct thread_data *data = (struct thread_data *) arg;

    int i = 0;
    80004f74:	00000a13          	li	s4,0
    80004f78:	01c0006f          	j	80004f94 <_ZN12ConsumerSync8consumerEPv+0x48>
        i++;

        putc(key);

        if (i % (5 * data->id) == 0) {
            Thread::dispatch();
    80004f7c:	ffffd097          	auipc	ra,0xffffd
    80004f80:	33c080e7          	jalr	828(ra) # 800022b8 <_ZN6Thread8dispatchEv>
    80004f84:	0500006f          	j	80004fd4 <_ZN12ConsumerSync8consumerEPv+0x88>
        }

        if (i % 80 == 0) {
            putc('\n');
    80004f88:	00a00513          	li	a0,10
    80004f8c:	ffffd097          	auipc	ra,0xffffd
    80004f90:	988080e7          	jalr	-1656(ra) # 80001914 <_Z4putcc>
    while (!threadEnd) {
    80004f94:	00007797          	auipc	a5,0x7
    80004f98:	f0c7a783          	lw	a5,-244(a5) # 8000bea0 <_ZL9threadEnd>
    80004f9c:	06079263          	bnez	a5,80005000 <_ZN12ConsumerSync8consumerEPv+0xb4>
        int key = data->buffer->get();
    80004fa0:	00893503          	ld	a0,8(s2)
    80004fa4:	00001097          	auipc	ra,0x1
    80004fa8:	b94080e7          	jalr	-1132(ra) # 80005b38 <_ZN9BufferCPP3getEv>
        i++;
    80004fac:	001a049b          	addiw	s1,s4,1
    80004fb0:	00048a1b          	sext.w	s4,s1
        putc(key);
    80004fb4:	0ff57513          	andi	a0,a0,255
    80004fb8:	ffffd097          	auipc	ra,0xffffd
    80004fbc:	95c080e7          	jalr	-1700(ra) # 80001914 <_Z4putcc>
        if (i % (5 * data->id) == 0) {
    80004fc0:	00092703          	lw	a4,0(s2)
    80004fc4:	0027179b          	slliw	a5,a4,0x2
    80004fc8:	00e787bb          	addw	a5,a5,a4
    80004fcc:	02f4e7bb          	remw	a5,s1,a5
    80004fd0:	fa0786e3          	beqz	a5,80004f7c <_ZN12ConsumerSync8consumerEPv+0x30>
        if (i % 80 == 0) {
    80004fd4:	05000793          	li	a5,80
    80004fd8:	02f4e4bb          	remw	s1,s1,a5
    80004fdc:	fa049ce3          	bnez	s1,80004f94 <_ZN12ConsumerSync8consumerEPv+0x48>
    80004fe0:	fa9ff06f          	j	80004f88 <_ZN12ConsumerSync8consumerEPv+0x3c>
        }
    }


    while (td->buffer->getCnt() > 0) {
        int key = td->buffer->get();
    80004fe4:	0209b783          	ld	a5,32(s3)
    80004fe8:	0087b503          	ld	a0,8(a5)
    80004fec:	00001097          	auipc	ra,0x1
    80004ff0:	b4c080e7          	jalr	-1204(ra) # 80005b38 <_ZN9BufferCPP3getEv>
        Console::putc(key);
    80004ff4:	0ff57513          	andi	a0,a0,255
    80004ff8:	ffffd097          	auipc	ra,0xffffd
    80004ffc:	1f0080e7          	jalr	496(ra) # 800021e8 <_ZN7Console4putcEc>
    while (td->buffer->getCnt() > 0) {
    80005000:	0209b783          	ld	a5,32(s3)
    80005004:	0087b503          	ld	a0,8(a5)
    80005008:	00001097          	auipc	ra,0x1
    8000500c:	bbc080e7          	jalr	-1092(ra) # 80005bc4 <_ZN9BufferCPP6getCntEv>
    80005010:	fca04ae3          	bgtz	a0,80004fe4 <_ZN12ConsumerSync8consumerEPv+0x98>
    }

    data->wait->signal();
    80005014:	01093503          	ld	a0,16(s2)
    80005018:	ffffd097          	auipc	ra,0xffffd
    8000501c:	3b0080e7          	jalr	944(ra) # 800023c8 <_ZN9Semaphore6signalEv>
}
    80005020:	02813083          	ld	ra,40(sp)
    80005024:	02013403          	ld	s0,32(sp)
    80005028:	01813483          	ld	s1,24(sp)
    8000502c:	01013903          	ld	s2,16(sp)
    80005030:	00813983          	ld	s3,8(sp)
    80005034:	00013a03          	ld	s4,0(sp)
    80005038:	03010113          	addi	sp,sp,48
    8000503c:	00008067          	ret

0000000080005040 <_Z29producerConsumer_CPP_Sync_APIv>:

void producerConsumer_CPP_Sync_API() {
    80005040:	f8010113          	addi	sp,sp,-128
    80005044:	06113c23          	sd	ra,120(sp)
    80005048:	06813823          	sd	s0,112(sp)
    8000504c:	06913423          	sd	s1,104(sp)
    80005050:	07213023          	sd	s2,96(sp)
    80005054:	05313c23          	sd	s3,88(sp)
    80005058:	05413823          	sd	s4,80(sp)
    8000505c:	05513423          	sd	s5,72(sp)
    80005060:	05613023          	sd	s6,64(sp)
    80005064:	03713c23          	sd	s7,56(sp)
    80005068:	03813823          	sd	s8,48(sp)
    8000506c:	03913423          	sd	s9,40(sp)
    80005070:	08010413          	addi	s0,sp,128
    for (int i = 0; i < threadNum; i++) {
        delete threads[i];
    }
    delete consumerThread;
    delete waitForAll;
    delete buffer;
    80005074:	00010b93          	mv	s7,sp
    printString("Unesite broj proizvodjaca?\n");
    80005078:	00004517          	auipc	a0,0x4
    8000507c:	0b850513          	addi	a0,a0,184 # 80009130 <CONSOLE_STATUS+0x120>
    80005080:	00000097          	auipc	ra,0x0
    80005084:	604080e7          	jalr	1540(ra) # 80005684 <_Z11printStringPKc>
    getString(input, 30);
    80005088:	01e00593          	li	a1,30
    8000508c:	f8040493          	addi	s1,s0,-128
    80005090:	00048513          	mv	a0,s1
    80005094:	00000097          	auipc	ra,0x0
    80005098:	678080e7          	jalr	1656(ra) # 8000570c <_Z9getStringPci>
    threadNum = stringToInt(input);
    8000509c:	00048513          	mv	a0,s1
    800050a0:	00000097          	auipc	ra,0x0
    800050a4:	744080e7          	jalr	1860(ra) # 800057e4 <_Z11stringToIntPKc>
    800050a8:	00050913          	mv	s2,a0
    printString("Unesite velicinu bafera?\n");
    800050ac:	00004517          	auipc	a0,0x4
    800050b0:	0a450513          	addi	a0,a0,164 # 80009150 <CONSOLE_STATUS+0x140>
    800050b4:	00000097          	auipc	ra,0x0
    800050b8:	5d0080e7          	jalr	1488(ra) # 80005684 <_Z11printStringPKc>
    getString(input, 30);
    800050bc:	01e00593          	li	a1,30
    800050c0:	00048513          	mv	a0,s1
    800050c4:	00000097          	auipc	ra,0x0
    800050c8:	648080e7          	jalr	1608(ra) # 8000570c <_Z9getStringPci>
    n = stringToInt(input);
    800050cc:	00048513          	mv	a0,s1
    800050d0:	00000097          	auipc	ra,0x0
    800050d4:	714080e7          	jalr	1812(ra) # 800057e4 <_Z11stringToIntPKc>
    800050d8:	00050493          	mv	s1,a0
    printString("Broj proizvodjaca "); printInt(threadNum);
    800050dc:	00004517          	auipc	a0,0x4
    800050e0:	09450513          	addi	a0,a0,148 # 80009170 <CONSOLE_STATUS+0x160>
    800050e4:	00000097          	auipc	ra,0x0
    800050e8:	5a0080e7          	jalr	1440(ra) # 80005684 <_Z11printStringPKc>
    800050ec:	00000613          	li	a2,0
    800050f0:	00a00593          	li	a1,10
    800050f4:	00090513          	mv	a0,s2
    800050f8:	00000097          	auipc	ra,0x0
    800050fc:	73c080e7          	jalr	1852(ra) # 80005834 <_Z8printIntiii>
    printString(" i velicina bafera "); printInt(n);
    80005100:	00004517          	auipc	a0,0x4
    80005104:	08850513          	addi	a0,a0,136 # 80009188 <CONSOLE_STATUS+0x178>
    80005108:	00000097          	auipc	ra,0x0
    8000510c:	57c080e7          	jalr	1404(ra) # 80005684 <_Z11printStringPKc>
    80005110:	00000613          	li	a2,0
    80005114:	00a00593          	li	a1,10
    80005118:	00048513          	mv	a0,s1
    8000511c:	00000097          	auipc	ra,0x0
    80005120:	718080e7          	jalr	1816(ra) # 80005834 <_Z8printIntiii>
    printString(".\n");
    80005124:	00004517          	auipc	a0,0x4
    80005128:	07c50513          	addi	a0,a0,124 # 800091a0 <CONSOLE_STATUS+0x190>
    8000512c:	00000097          	auipc	ra,0x0
    80005130:	558080e7          	jalr	1368(ra) # 80005684 <_Z11printStringPKc>
    if(threadNum > n) {
    80005134:	0324c463          	blt	s1,s2,8000515c <_Z29producerConsumer_CPP_Sync_APIv+0x11c>
    } else if (threadNum < 1) {
    80005138:	03205c63          	blez	s2,80005170 <_Z29producerConsumer_CPP_Sync_APIv+0x130>
    BufferCPP *buffer = new BufferCPP(n);
    8000513c:	03800513          	li	a0,56
    80005140:	ffffd097          	auipc	ra,0xffffd
    80005144:	fc8080e7          	jalr	-56(ra) # 80002108 <_Znwm>
    80005148:	00050a93          	mv	s5,a0
    8000514c:	00048593          	mv	a1,s1
    80005150:	00001097          	auipc	ra,0x1
    80005154:	804080e7          	jalr	-2044(ra) # 80005954 <_ZN9BufferCPPC1Ei>
    80005158:	0300006f          	j	80005188 <_Z29producerConsumer_CPP_Sync_APIv+0x148>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    8000515c:	00004517          	auipc	a0,0x4
    80005160:	04c50513          	addi	a0,a0,76 # 800091a8 <CONSOLE_STATUS+0x198>
    80005164:	00000097          	auipc	ra,0x0
    80005168:	520080e7          	jalr	1312(ra) # 80005684 <_Z11printStringPKc>
        return;
    8000516c:	0140006f          	j	80005180 <_Z29producerConsumer_CPP_Sync_APIv+0x140>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    80005170:	00004517          	auipc	a0,0x4
    80005174:	07850513          	addi	a0,a0,120 # 800091e8 <CONSOLE_STATUS+0x1d8>
    80005178:	00000097          	auipc	ra,0x0
    8000517c:	50c080e7          	jalr	1292(ra) # 80005684 <_Z11printStringPKc>
        return;
    80005180:	000b8113          	mv	sp,s7
    80005184:	2380006f          	j	800053bc <_Z29producerConsumer_CPP_Sync_APIv+0x37c>
    waitForAll = new Semaphore(0);
    80005188:	01000513          	li	a0,16
    8000518c:	ffffd097          	auipc	ra,0xffffd
    80005190:	f7c080e7          	jalr	-132(ra) # 80002108 <_Znwm>
    80005194:	00050493          	mv	s1,a0
    80005198:	00000593          	li	a1,0
    8000519c:	ffffd097          	auipc	ra,0xffffd
    800051a0:	1c4080e7          	jalr	452(ra) # 80002360 <_ZN9SemaphoreC1Ej>
    800051a4:	00007797          	auipc	a5,0x7
    800051a8:	d097b223          	sd	s1,-764(a5) # 8000bea8 <_ZL10waitForAll>
    Thread* threads[threadNum];
    800051ac:	00391793          	slli	a5,s2,0x3
    800051b0:	00f78793          	addi	a5,a5,15
    800051b4:	ff07f793          	andi	a5,a5,-16
    800051b8:	40f10133          	sub	sp,sp,a5
    800051bc:	00010993          	mv	s3,sp
    struct thread_data data[threadNum + 1];
    800051c0:	0019071b          	addiw	a4,s2,1
    800051c4:	00171793          	slli	a5,a4,0x1
    800051c8:	00e787b3          	add	a5,a5,a4
    800051cc:	00379793          	slli	a5,a5,0x3
    800051d0:	00f78793          	addi	a5,a5,15
    800051d4:	ff07f793          	andi	a5,a5,-16
    800051d8:	40f10133          	sub	sp,sp,a5
    800051dc:	00010a13          	mv	s4,sp
    data[threadNum].id = threadNum;
    800051e0:	00191c13          	slli	s8,s2,0x1
    800051e4:	012c07b3          	add	a5,s8,s2
    800051e8:	00379793          	slli	a5,a5,0x3
    800051ec:	00fa07b3          	add	a5,s4,a5
    800051f0:	0127a023          	sw	s2,0(a5)
    data[threadNum].buffer = buffer;
    800051f4:	0157b423          	sd	s5,8(a5)
    data[threadNum].wait = waitForAll;
    800051f8:	0097b823          	sd	s1,16(a5)
    consumerThread = new ConsumerSync(data+threadNum);
    800051fc:	02800513          	li	a0,40
    80005200:	ffffd097          	auipc	ra,0xffffd
    80005204:	f08080e7          	jalr	-248(ra) # 80002108 <_Znwm>
    80005208:	00050b13          	mv	s6,a0
    8000520c:	012c0c33          	add	s8,s8,s2
    80005210:	003c1c13          	slli	s8,s8,0x3
    80005214:	018a0c33          	add	s8,s4,s8
    ConsumerSync(thread_data* _td):Thread(), td(_td) {}
    80005218:	ffffd097          	auipc	ra,0xffffd
    8000521c:	028080e7          	jalr	40(ra) # 80002240 <_ZN6ThreadC1Ev>
    80005220:	00007797          	auipc	a5,0x7
    80005224:	8d078793          	addi	a5,a5,-1840 # 8000baf0 <_ZTV12ConsumerSync+0x10>
    80005228:	00fb3023          	sd	a5,0(s6)
    8000522c:	038b3023          	sd	s8,32(s6)
    consumerThread->start();
    80005230:	000b0513          	mv	a0,s6
    80005234:	ffffd097          	auipc	ra,0xffffd
    80005238:	03c080e7          	jalr	60(ra) # 80002270 <_ZN6Thread5startEv>
    for (int i = 0; i < threadNum; i++) {
    8000523c:	00000493          	li	s1,0
    80005240:	0380006f          	j	80005278 <_Z29producerConsumer_CPP_Sync_APIv+0x238>
    ProducerSync(thread_data* _td):Thread(), td(_td) {}
    80005244:	00007797          	auipc	a5,0x7
    80005248:	88478793          	addi	a5,a5,-1916 # 8000bac8 <_ZTV12ProducerSync+0x10>
    8000524c:	00fcb023          	sd	a5,0(s9)
    80005250:	038cb023          	sd	s8,32(s9)
            threads[i] = new ProducerSync(data+i);
    80005254:	00349793          	slli	a5,s1,0x3
    80005258:	00f987b3          	add	a5,s3,a5
    8000525c:	0197b023          	sd	s9,0(a5)
        threads[i]->start();
    80005260:	00349793          	slli	a5,s1,0x3
    80005264:	00f987b3          	add	a5,s3,a5
    80005268:	0007b503          	ld	a0,0(a5)
    8000526c:	ffffd097          	auipc	ra,0xffffd
    80005270:	004080e7          	jalr	4(ra) # 80002270 <_ZN6Thread5startEv>
    for (int i = 0; i < threadNum; i++) {
    80005274:	0014849b          	addiw	s1,s1,1
    80005278:	0b24d063          	bge	s1,s2,80005318 <_Z29producerConsumer_CPP_Sync_APIv+0x2d8>
        data[i].id = i;
    8000527c:	00149793          	slli	a5,s1,0x1
    80005280:	009787b3          	add	a5,a5,s1
    80005284:	00379793          	slli	a5,a5,0x3
    80005288:	00fa07b3          	add	a5,s4,a5
    8000528c:	0097a023          	sw	s1,0(a5)
        data[i].buffer = buffer;
    80005290:	0157b423          	sd	s5,8(a5)
        data[i].wait = waitForAll;
    80005294:	00007717          	auipc	a4,0x7
    80005298:	c1473703          	ld	a4,-1004(a4) # 8000bea8 <_ZL10waitForAll>
    8000529c:	00e7b823          	sd	a4,16(a5)
        if(i>0) {
    800052a0:	02905863          	blez	s1,800052d0 <_Z29producerConsumer_CPP_Sync_APIv+0x290>
            threads[i] = new ProducerSync(data+i);
    800052a4:	02800513          	li	a0,40
    800052a8:	ffffd097          	auipc	ra,0xffffd
    800052ac:	e60080e7          	jalr	-416(ra) # 80002108 <_Znwm>
    800052b0:	00050c93          	mv	s9,a0
    800052b4:	00149c13          	slli	s8,s1,0x1
    800052b8:	009c0c33          	add	s8,s8,s1
    800052bc:	003c1c13          	slli	s8,s8,0x3
    800052c0:	018a0c33          	add	s8,s4,s8
    ProducerSync(thread_data* _td):Thread(), td(_td) {}
    800052c4:	ffffd097          	auipc	ra,0xffffd
    800052c8:	f7c080e7          	jalr	-132(ra) # 80002240 <_ZN6ThreadC1Ev>
    800052cc:	f79ff06f          	j	80005244 <_Z29producerConsumer_CPP_Sync_APIv+0x204>
            threads[i] = new ProducerKeyboard(data+i);
    800052d0:	02800513          	li	a0,40
    800052d4:	ffffd097          	auipc	ra,0xffffd
    800052d8:	e34080e7          	jalr	-460(ra) # 80002108 <_Znwm>
    800052dc:	00050c93          	mv	s9,a0
    800052e0:	00149c13          	slli	s8,s1,0x1
    800052e4:	009c0c33          	add	s8,s8,s1
    800052e8:	003c1c13          	slli	s8,s8,0x3
    800052ec:	018a0c33          	add	s8,s4,s8
    ProducerKeyboard(thread_data* _td):Thread(), td(_td) {}
    800052f0:	ffffd097          	auipc	ra,0xffffd
    800052f4:	f50080e7          	jalr	-176(ra) # 80002240 <_ZN6ThreadC1Ev>
    800052f8:	00006797          	auipc	a5,0x6
    800052fc:	7a878793          	addi	a5,a5,1960 # 8000baa0 <_ZTV16ProducerKeyboard+0x10>
    80005300:	00fcb023          	sd	a5,0(s9)
    80005304:	038cb023          	sd	s8,32(s9)
            threads[i] = new ProducerKeyboard(data+i);
    80005308:	00349793          	slli	a5,s1,0x3
    8000530c:	00f987b3          	add	a5,s3,a5
    80005310:	0197b023          	sd	s9,0(a5)
    80005314:	f4dff06f          	j	80005260 <_Z29producerConsumer_CPP_Sync_APIv+0x220>
    Thread::dispatch();
    80005318:	ffffd097          	auipc	ra,0xffffd
    8000531c:	fa0080e7          	jalr	-96(ra) # 800022b8 <_ZN6Thread8dispatchEv>
    for (int i = 0; i <= threadNum; i++) {
    80005320:	00000493          	li	s1,0
    80005324:	00994e63          	blt	s2,s1,80005340 <_Z29producerConsumer_CPP_Sync_APIv+0x300>
        waitForAll->wait();
    80005328:	00007517          	auipc	a0,0x7
    8000532c:	b8053503          	ld	a0,-1152(a0) # 8000bea8 <_ZL10waitForAll>
    80005330:	ffffd097          	auipc	ra,0xffffd
    80005334:	06c080e7          	jalr	108(ra) # 8000239c <_ZN9Semaphore4waitEv>
    for (int i = 0; i <= threadNum; i++) {
    80005338:	0014849b          	addiw	s1,s1,1
    8000533c:	fe9ff06f          	j	80005324 <_Z29producerConsumer_CPP_Sync_APIv+0x2e4>
    for (int i = 0; i < threadNum; i++) {
    80005340:	00000493          	li	s1,0
    80005344:	0080006f          	j	8000534c <_Z29producerConsumer_CPP_Sync_APIv+0x30c>
    80005348:	0014849b          	addiw	s1,s1,1
    8000534c:	0324d263          	bge	s1,s2,80005370 <_Z29producerConsumer_CPP_Sync_APIv+0x330>
        delete threads[i];
    80005350:	00349793          	slli	a5,s1,0x3
    80005354:	00f987b3          	add	a5,s3,a5
    80005358:	0007b503          	ld	a0,0(a5)
    8000535c:	fe0506e3          	beqz	a0,80005348 <_Z29producerConsumer_CPP_Sync_APIv+0x308>
    80005360:	00053783          	ld	a5,0(a0)
    80005364:	0087b783          	ld	a5,8(a5)
    80005368:	000780e7          	jalr	a5
    8000536c:	fddff06f          	j	80005348 <_Z29producerConsumer_CPP_Sync_APIv+0x308>
    delete consumerThread;
    80005370:	000b0a63          	beqz	s6,80005384 <_Z29producerConsumer_CPP_Sync_APIv+0x344>
    80005374:	000b3783          	ld	a5,0(s6)
    80005378:	0087b783          	ld	a5,8(a5)
    8000537c:	000b0513          	mv	a0,s6
    80005380:	000780e7          	jalr	a5
    delete waitForAll;
    80005384:	00007517          	auipc	a0,0x7
    80005388:	b2453503          	ld	a0,-1244(a0) # 8000bea8 <_ZL10waitForAll>
    8000538c:	00050863          	beqz	a0,8000539c <_Z29producerConsumer_CPP_Sync_APIv+0x35c>
    80005390:	00053783          	ld	a5,0(a0)
    80005394:	0087b783          	ld	a5,8(a5)
    80005398:	000780e7          	jalr	a5
    delete buffer;
    8000539c:	000a8e63          	beqz	s5,800053b8 <_Z29producerConsumer_CPP_Sync_APIv+0x378>
    800053a0:	000a8513          	mv	a0,s5
    800053a4:	00001097          	auipc	ra,0x1
    800053a8:	8a8080e7          	jalr	-1880(ra) # 80005c4c <_ZN9BufferCPPD1Ev>
    800053ac:	000a8513          	mv	a0,s5
    800053b0:	ffffd097          	auipc	ra,0xffffd
    800053b4:	d80080e7          	jalr	-640(ra) # 80002130 <_ZdlPv>
    800053b8:	000b8113          	mv	sp,s7

}
    800053bc:	f8040113          	addi	sp,s0,-128
    800053c0:	07813083          	ld	ra,120(sp)
    800053c4:	07013403          	ld	s0,112(sp)
    800053c8:	06813483          	ld	s1,104(sp)
    800053cc:	06013903          	ld	s2,96(sp)
    800053d0:	05813983          	ld	s3,88(sp)
    800053d4:	05013a03          	ld	s4,80(sp)
    800053d8:	04813a83          	ld	s5,72(sp)
    800053dc:	04013b03          	ld	s6,64(sp)
    800053e0:	03813b83          	ld	s7,56(sp)
    800053e4:	03013c03          	ld	s8,48(sp)
    800053e8:	02813c83          	ld	s9,40(sp)
    800053ec:	08010113          	addi	sp,sp,128
    800053f0:	00008067          	ret
    800053f4:	00050493          	mv	s1,a0
    BufferCPP *buffer = new BufferCPP(n);
    800053f8:	000a8513          	mv	a0,s5
    800053fc:	ffffd097          	auipc	ra,0xffffd
    80005400:	d34080e7          	jalr	-716(ra) # 80002130 <_ZdlPv>
    80005404:	00048513          	mv	a0,s1
    80005408:	00008097          	auipc	ra,0x8
    8000540c:	b80080e7          	jalr	-1152(ra) # 8000cf88 <_Unwind_Resume>
    80005410:	00050913          	mv	s2,a0
    waitForAll = new Semaphore(0);
    80005414:	00048513          	mv	a0,s1
    80005418:	ffffd097          	auipc	ra,0xffffd
    8000541c:	d18080e7          	jalr	-744(ra) # 80002130 <_ZdlPv>
    80005420:	00090513          	mv	a0,s2
    80005424:	00008097          	auipc	ra,0x8
    80005428:	b64080e7          	jalr	-1180(ra) # 8000cf88 <_Unwind_Resume>
    8000542c:	00050493          	mv	s1,a0
    consumerThread = new ConsumerSync(data+threadNum);
    80005430:	000b0513          	mv	a0,s6
    80005434:	ffffd097          	auipc	ra,0xffffd
    80005438:	cfc080e7          	jalr	-772(ra) # 80002130 <_ZdlPv>
    8000543c:	00048513          	mv	a0,s1
    80005440:	00008097          	auipc	ra,0x8
    80005444:	b48080e7          	jalr	-1208(ra) # 8000cf88 <_Unwind_Resume>
    80005448:	00050493          	mv	s1,a0
            threads[i] = new ProducerSync(data+i);
    8000544c:	000c8513          	mv	a0,s9
    80005450:	ffffd097          	auipc	ra,0xffffd
    80005454:	ce0080e7          	jalr	-800(ra) # 80002130 <_ZdlPv>
    80005458:	00048513          	mv	a0,s1
    8000545c:	00008097          	auipc	ra,0x8
    80005460:	b2c080e7          	jalr	-1236(ra) # 8000cf88 <_Unwind_Resume>
    80005464:	00050493          	mv	s1,a0
            threads[i] = new ProducerKeyboard(data+i);
    80005468:	000c8513          	mv	a0,s9
    8000546c:	ffffd097          	auipc	ra,0xffffd
    80005470:	cc4080e7          	jalr	-828(ra) # 80002130 <_ZdlPv>
    80005474:	00048513          	mv	a0,s1
    80005478:	00008097          	auipc	ra,0x8
    8000547c:	b10080e7          	jalr	-1264(ra) # 8000cf88 <_Unwind_Resume>

0000000080005480 <_ZN12ConsumerSyncD1Ev>:
class ConsumerSync:public Thread {
    80005480:	ff010113          	addi	sp,sp,-16
    80005484:	00113423          	sd	ra,8(sp)
    80005488:	00813023          	sd	s0,0(sp)
    8000548c:	01010413          	addi	s0,sp,16
    80005490:	00006797          	auipc	a5,0x6
    80005494:	66078793          	addi	a5,a5,1632 # 8000baf0 <_ZTV12ConsumerSync+0x10>
    80005498:	00f53023          	sd	a5,0(a0)
    8000549c:	ffffd097          	auipc	ra,0xffffd
    800054a0:	bd4080e7          	jalr	-1068(ra) # 80002070 <_ZN6ThreadD1Ev>
    800054a4:	00813083          	ld	ra,8(sp)
    800054a8:	00013403          	ld	s0,0(sp)
    800054ac:	01010113          	addi	sp,sp,16
    800054b0:	00008067          	ret

00000000800054b4 <_ZN12ConsumerSyncD0Ev>:
    800054b4:	fe010113          	addi	sp,sp,-32
    800054b8:	00113c23          	sd	ra,24(sp)
    800054bc:	00813823          	sd	s0,16(sp)
    800054c0:	00913423          	sd	s1,8(sp)
    800054c4:	02010413          	addi	s0,sp,32
    800054c8:	00050493          	mv	s1,a0
    800054cc:	00006797          	auipc	a5,0x6
    800054d0:	62478793          	addi	a5,a5,1572 # 8000baf0 <_ZTV12ConsumerSync+0x10>
    800054d4:	00f53023          	sd	a5,0(a0)
    800054d8:	ffffd097          	auipc	ra,0xffffd
    800054dc:	b98080e7          	jalr	-1128(ra) # 80002070 <_ZN6ThreadD1Ev>
    800054e0:	00048513          	mv	a0,s1
    800054e4:	ffffd097          	auipc	ra,0xffffd
    800054e8:	c4c080e7          	jalr	-948(ra) # 80002130 <_ZdlPv>
    800054ec:	01813083          	ld	ra,24(sp)
    800054f0:	01013403          	ld	s0,16(sp)
    800054f4:	00813483          	ld	s1,8(sp)
    800054f8:	02010113          	addi	sp,sp,32
    800054fc:	00008067          	ret

0000000080005500 <_ZN12ProducerSyncD1Ev>:
class ProducerSync:public Thread {
    80005500:	ff010113          	addi	sp,sp,-16
    80005504:	00113423          	sd	ra,8(sp)
    80005508:	00813023          	sd	s0,0(sp)
    8000550c:	01010413          	addi	s0,sp,16
    80005510:	00006797          	auipc	a5,0x6
    80005514:	5b878793          	addi	a5,a5,1464 # 8000bac8 <_ZTV12ProducerSync+0x10>
    80005518:	00f53023          	sd	a5,0(a0)
    8000551c:	ffffd097          	auipc	ra,0xffffd
    80005520:	b54080e7          	jalr	-1196(ra) # 80002070 <_ZN6ThreadD1Ev>
    80005524:	00813083          	ld	ra,8(sp)
    80005528:	00013403          	ld	s0,0(sp)
    8000552c:	01010113          	addi	sp,sp,16
    80005530:	00008067          	ret

0000000080005534 <_ZN12ProducerSyncD0Ev>:
    80005534:	fe010113          	addi	sp,sp,-32
    80005538:	00113c23          	sd	ra,24(sp)
    8000553c:	00813823          	sd	s0,16(sp)
    80005540:	00913423          	sd	s1,8(sp)
    80005544:	02010413          	addi	s0,sp,32
    80005548:	00050493          	mv	s1,a0
    8000554c:	00006797          	auipc	a5,0x6
    80005550:	57c78793          	addi	a5,a5,1404 # 8000bac8 <_ZTV12ProducerSync+0x10>
    80005554:	00f53023          	sd	a5,0(a0)
    80005558:	ffffd097          	auipc	ra,0xffffd
    8000555c:	b18080e7          	jalr	-1256(ra) # 80002070 <_ZN6ThreadD1Ev>
    80005560:	00048513          	mv	a0,s1
    80005564:	ffffd097          	auipc	ra,0xffffd
    80005568:	bcc080e7          	jalr	-1076(ra) # 80002130 <_ZdlPv>
    8000556c:	01813083          	ld	ra,24(sp)
    80005570:	01013403          	ld	s0,16(sp)
    80005574:	00813483          	ld	s1,8(sp)
    80005578:	02010113          	addi	sp,sp,32
    8000557c:	00008067          	ret

0000000080005580 <_ZN16ProducerKeyboardD1Ev>:
class ProducerKeyboard:public Thread {
    80005580:	ff010113          	addi	sp,sp,-16
    80005584:	00113423          	sd	ra,8(sp)
    80005588:	00813023          	sd	s0,0(sp)
    8000558c:	01010413          	addi	s0,sp,16
    80005590:	00006797          	auipc	a5,0x6
    80005594:	51078793          	addi	a5,a5,1296 # 8000baa0 <_ZTV16ProducerKeyboard+0x10>
    80005598:	00f53023          	sd	a5,0(a0)
    8000559c:	ffffd097          	auipc	ra,0xffffd
    800055a0:	ad4080e7          	jalr	-1324(ra) # 80002070 <_ZN6ThreadD1Ev>
    800055a4:	00813083          	ld	ra,8(sp)
    800055a8:	00013403          	ld	s0,0(sp)
    800055ac:	01010113          	addi	sp,sp,16
    800055b0:	00008067          	ret

00000000800055b4 <_ZN16ProducerKeyboardD0Ev>:
    800055b4:	fe010113          	addi	sp,sp,-32
    800055b8:	00113c23          	sd	ra,24(sp)
    800055bc:	00813823          	sd	s0,16(sp)
    800055c0:	00913423          	sd	s1,8(sp)
    800055c4:	02010413          	addi	s0,sp,32
    800055c8:	00050493          	mv	s1,a0
    800055cc:	00006797          	auipc	a5,0x6
    800055d0:	4d478793          	addi	a5,a5,1236 # 8000baa0 <_ZTV16ProducerKeyboard+0x10>
    800055d4:	00f53023          	sd	a5,0(a0)
    800055d8:	ffffd097          	auipc	ra,0xffffd
    800055dc:	a98080e7          	jalr	-1384(ra) # 80002070 <_ZN6ThreadD1Ev>
    800055e0:	00048513          	mv	a0,s1
    800055e4:	ffffd097          	auipc	ra,0xffffd
    800055e8:	b4c080e7          	jalr	-1204(ra) # 80002130 <_ZdlPv>
    800055ec:	01813083          	ld	ra,24(sp)
    800055f0:	01013403          	ld	s0,16(sp)
    800055f4:	00813483          	ld	s1,8(sp)
    800055f8:	02010113          	addi	sp,sp,32
    800055fc:	00008067          	ret

0000000080005600 <_ZN16ProducerKeyboard3runEv>:
    void run() override {
    80005600:	ff010113          	addi	sp,sp,-16
    80005604:	00113423          	sd	ra,8(sp)
    80005608:	00813023          	sd	s0,0(sp)
    8000560c:	01010413          	addi	s0,sp,16
        producerKeyboard(td);
    80005610:	02053583          	ld	a1,32(a0)
    80005614:	fffff097          	auipc	ra,0xfffff
    80005618:	7e4080e7          	jalr	2020(ra) # 80004df8 <_ZN16ProducerKeyboard16producerKeyboardEPv>
    }
    8000561c:	00813083          	ld	ra,8(sp)
    80005620:	00013403          	ld	s0,0(sp)
    80005624:	01010113          	addi	sp,sp,16
    80005628:	00008067          	ret

000000008000562c <_ZN12ProducerSync3runEv>:
    void run() override {
    8000562c:	ff010113          	addi	sp,sp,-16
    80005630:	00113423          	sd	ra,8(sp)
    80005634:	00813023          	sd	s0,0(sp)
    80005638:	01010413          	addi	s0,sp,16
        producer(td);
    8000563c:	02053583          	ld	a1,32(a0)
    80005640:	00000097          	auipc	ra,0x0
    80005644:	878080e7          	jalr	-1928(ra) # 80004eb8 <_ZN12ProducerSync8producerEPv>
    }
    80005648:	00813083          	ld	ra,8(sp)
    8000564c:	00013403          	ld	s0,0(sp)
    80005650:	01010113          	addi	sp,sp,16
    80005654:	00008067          	ret

0000000080005658 <_ZN12ConsumerSync3runEv>:
    void run() override {
    80005658:	ff010113          	addi	sp,sp,-16
    8000565c:	00113423          	sd	ra,8(sp)
    80005660:	00813023          	sd	s0,0(sp)
    80005664:	01010413          	addi	s0,sp,16
        consumer(td);
    80005668:	02053583          	ld	a1,32(a0)
    8000566c:	00000097          	auipc	ra,0x0
    80005670:	8e0080e7          	jalr	-1824(ra) # 80004f4c <_ZN12ConsumerSync8consumerEPv>
    }
    80005674:	00813083          	ld	ra,8(sp)
    80005678:	00013403          	ld	s0,0(sp)
    8000567c:	01010113          	addi	sp,sp,16
    80005680:	00008067          	ret

0000000080005684 <_Z11printStringPKc>:

#define LOCK() while(copy_and_swap(lockPrint, 0, 1)) thread_dispatch()
#define UNLOCK() while(copy_and_swap(lockPrint, 1, 0))

void printString(char const *string)
{
    80005684:	fe010113          	addi	sp,sp,-32
    80005688:	00113c23          	sd	ra,24(sp)
    8000568c:	00813823          	sd	s0,16(sp)
    80005690:	00913423          	sd	s1,8(sp)
    80005694:	02010413          	addi	s0,sp,32
    80005698:	00050493          	mv	s1,a0
    LOCK();
    8000569c:	00100613          	li	a2,1
    800056a0:	00000593          	li	a1,0
    800056a4:	00007517          	auipc	a0,0x7
    800056a8:	80c50513          	addi	a0,a0,-2036 # 8000beb0 <lockPrint>
    800056ac:	ffffc097          	auipc	ra,0xffffc
    800056b0:	acc080e7          	jalr	-1332(ra) # 80001178 <copy_and_swap>
    800056b4:	00050863          	beqz	a0,800056c4 <_Z11printStringPKc+0x40>
    800056b8:	ffffc097          	auipc	ra,0xffffc
    800056bc:	06c080e7          	jalr	108(ra) # 80001724 <_Z15thread_dispatchv>
    800056c0:	fddff06f          	j	8000569c <_Z11printStringPKc+0x18>
    while (*string != '\0')
    800056c4:	0004c503          	lbu	a0,0(s1)
    800056c8:	00050a63          	beqz	a0,800056dc <_Z11printStringPKc+0x58>
    {
        putc(*string);
    800056cc:	ffffc097          	auipc	ra,0xffffc
    800056d0:	248080e7          	jalr	584(ra) # 80001914 <_Z4putcc>
        string++;
    800056d4:	00148493          	addi	s1,s1,1
    while (*string != '\0')
    800056d8:	fedff06f          	j	800056c4 <_Z11printStringPKc+0x40>
    }
    UNLOCK();
    800056dc:	00000613          	li	a2,0
    800056e0:	00100593          	li	a1,1
    800056e4:	00006517          	auipc	a0,0x6
    800056e8:	7cc50513          	addi	a0,a0,1996 # 8000beb0 <lockPrint>
    800056ec:	ffffc097          	auipc	ra,0xffffc
    800056f0:	a8c080e7          	jalr	-1396(ra) # 80001178 <copy_and_swap>
    800056f4:	fe0514e3          	bnez	a0,800056dc <_Z11printStringPKc+0x58>
}
    800056f8:	01813083          	ld	ra,24(sp)
    800056fc:	01013403          	ld	s0,16(sp)
    80005700:	00813483          	ld	s1,8(sp)
    80005704:	02010113          	addi	sp,sp,32
    80005708:	00008067          	ret

000000008000570c <_Z9getStringPci>:

char* getString(char *buf, int max) {
    8000570c:	fd010113          	addi	sp,sp,-48
    80005710:	02113423          	sd	ra,40(sp)
    80005714:	02813023          	sd	s0,32(sp)
    80005718:	00913c23          	sd	s1,24(sp)
    8000571c:	01213823          	sd	s2,16(sp)
    80005720:	01313423          	sd	s3,8(sp)
    80005724:	01413023          	sd	s4,0(sp)
    80005728:	03010413          	addi	s0,sp,48
    8000572c:	00050993          	mv	s3,a0
    80005730:	00058a13          	mv	s4,a1
    LOCK();
    80005734:	00100613          	li	a2,1
    80005738:	00000593          	li	a1,0
    8000573c:	00006517          	auipc	a0,0x6
    80005740:	77450513          	addi	a0,a0,1908 # 8000beb0 <lockPrint>
    80005744:	ffffc097          	auipc	ra,0xffffc
    80005748:	a34080e7          	jalr	-1484(ra) # 80001178 <copy_and_swap>
    8000574c:	00050863          	beqz	a0,8000575c <_Z9getStringPci+0x50>
    80005750:	ffffc097          	auipc	ra,0xffffc
    80005754:	fd4080e7          	jalr	-44(ra) # 80001724 <_Z15thread_dispatchv>
    80005758:	fddff06f          	j	80005734 <_Z9getStringPci+0x28>
    int i, cc;
    char c;

    for(i=0; i+1 < max; ){
    8000575c:	00000913          	li	s2,0
    80005760:	00090493          	mv	s1,s2
    80005764:	0019091b          	addiw	s2,s2,1
    80005768:	03495a63          	bge	s2,s4,8000579c <_Z9getStringPci+0x90>
        cc = getc();
    8000576c:	ffffc097          	auipc	ra,0xffffc
    80005770:	1cc080e7          	jalr	460(ra) # 80001938 <_Z4getcv>
        if(cc < 1)
    80005774:	02050463          	beqz	a0,8000579c <_Z9getStringPci+0x90>
            break;
        c = cc;
        buf[i++] = c;
    80005778:	009984b3          	add	s1,s3,s1
    8000577c:	00a48023          	sb	a0,0(s1)
        if(c == '\n' || c == '\r')
    80005780:	00a00793          	li	a5,10
    80005784:	00f50a63          	beq	a0,a5,80005798 <_Z9getStringPci+0x8c>
    80005788:	00d00793          	li	a5,13
    8000578c:	fcf51ae3          	bne	a0,a5,80005760 <_Z9getStringPci+0x54>
        buf[i++] = c;
    80005790:	00090493          	mv	s1,s2
    80005794:	0080006f          	j	8000579c <_Z9getStringPci+0x90>
    80005798:	00090493          	mv	s1,s2
            break;
    }
    buf[i] = '\0';
    8000579c:	009984b3          	add	s1,s3,s1
    800057a0:	00048023          	sb	zero,0(s1)

    UNLOCK();
    800057a4:	00000613          	li	a2,0
    800057a8:	00100593          	li	a1,1
    800057ac:	00006517          	auipc	a0,0x6
    800057b0:	70450513          	addi	a0,a0,1796 # 8000beb0 <lockPrint>
    800057b4:	ffffc097          	auipc	ra,0xffffc
    800057b8:	9c4080e7          	jalr	-1596(ra) # 80001178 <copy_and_swap>
    800057bc:	fe0514e3          	bnez	a0,800057a4 <_Z9getStringPci+0x98>
    return buf;
}
    800057c0:	00098513          	mv	a0,s3
    800057c4:	02813083          	ld	ra,40(sp)
    800057c8:	02013403          	ld	s0,32(sp)
    800057cc:	01813483          	ld	s1,24(sp)
    800057d0:	01013903          	ld	s2,16(sp)
    800057d4:	00813983          	ld	s3,8(sp)
    800057d8:	00013a03          	ld	s4,0(sp)
    800057dc:	03010113          	addi	sp,sp,48
    800057e0:	00008067          	ret

00000000800057e4 <_Z11stringToIntPKc>:

int stringToInt(const char *s) {
    800057e4:	ff010113          	addi	sp,sp,-16
    800057e8:	00813423          	sd	s0,8(sp)
    800057ec:	01010413          	addi	s0,sp,16
    800057f0:	00050693          	mv	a3,a0
    int n;

    n = 0;
    800057f4:	00000513          	li	a0,0
    while ('0' <= *s && *s <= '9')
    800057f8:	0006c603          	lbu	a2,0(a3)
    800057fc:	fd06071b          	addiw	a4,a2,-48
    80005800:	0ff77713          	andi	a4,a4,255
    80005804:	00900793          	li	a5,9
    80005808:	02e7e063          	bltu	a5,a4,80005828 <_Z11stringToIntPKc+0x44>
        n = n * 10 + *s++ - '0';
    8000580c:	0025179b          	slliw	a5,a0,0x2
    80005810:	00a787bb          	addw	a5,a5,a0
    80005814:	0017979b          	slliw	a5,a5,0x1
    80005818:	00168693          	addi	a3,a3,1
    8000581c:	00c787bb          	addw	a5,a5,a2
    80005820:	fd07851b          	addiw	a0,a5,-48
    while ('0' <= *s && *s <= '9')
    80005824:	fd5ff06f          	j	800057f8 <_Z11stringToIntPKc+0x14>
    return n;
}
    80005828:	00813403          	ld	s0,8(sp)
    8000582c:	01010113          	addi	sp,sp,16
    80005830:	00008067          	ret

0000000080005834 <_Z8printIntiii>:

char digits[] = "0123456789ABCDEF";

void printInt(int xx, int base, int sgn)
{
    80005834:	fc010113          	addi	sp,sp,-64
    80005838:	02113c23          	sd	ra,56(sp)
    8000583c:	02813823          	sd	s0,48(sp)
    80005840:	02913423          	sd	s1,40(sp)
    80005844:	03213023          	sd	s2,32(sp)
    80005848:	01313c23          	sd	s3,24(sp)
    8000584c:	04010413          	addi	s0,sp,64
    80005850:	00050493          	mv	s1,a0
    80005854:	00058913          	mv	s2,a1
    80005858:	00060993          	mv	s3,a2
    LOCK();
    8000585c:	00100613          	li	a2,1
    80005860:	00000593          	li	a1,0
    80005864:	00006517          	auipc	a0,0x6
    80005868:	64c50513          	addi	a0,a0,1612 # 8000beb0 <lockPrint>
    8000586c:	ffffc097          	auipc	ra,0xffffc
    80005870:	90c080e7          	jalr	-1780(ra) # 80001178 <copy_and_swap>
    80005874:	00050863          	beqz	a0,80005884 <_Z8printIntiii+0x50>
    80005878:	ffffc097          	auipc	ra,0xffffc
    8000587c:	eac080e7          	jalr	-340(ra) # 80001724 <_Z15thread_dispatchv>
    80005880:	fddff06f          	j	8000585c <_Z8printIntiii+0x28>
    char buf[16];
    int i, neg;
    uint x;

    neg = 0;
    if(sgn && xx < 0){
    80005884:	00098463          	beqz	s3,8000588c <_Z8printIntiii+0x58>
    80005888:	0804c463          	bltz	s1,80005910 <_Z8printIntiii+0xdc>
        neg = 1;
        x = -xx;
    } else {
        x = xx;
    8000588c:	0004851b          	sext.w	a0,s1
    neg = 0;
    80005890:	00000593          	li	a1,0
    }

    i = 0;
    80005894:	00000493          	li	s1,0
    do{
        buf[i++] = digits[x % base];
    80005898:	0009079b          	sext.w	a5,s2
    8000589c:	0325773b          	remuw	a4,a0,s2
    800058a0:	00048613          	mv	a2,s1
    800058a4:	0014849b          	addiw	s1,s1,1
    800058a8:	02071693          	slli	a3,a4,0x20
    800058ac:	0206d693          	srli	a3,a3,0x20
    800058b0:	00006717          	auipc	a4,0x6
    800058b4:	25870713          	addi	a4,a4,600 # 8000bb08 <digits>
    800058b8:	00d70733          	add	a4,a4,a3
    800058bc:	00074683          	lbu	a3,0(a4)
    800058c0:	fd040713          	addi	a4,s0,-48
    800058c4:	00c70733          	add	a4,a4,a2
    800058c8:	fed70823          	sb	a3,-16(a4)
    }while((x /= base) != 0);
    800058cc:	0005071b          	sext.w	a4,a0
    800058d0:	0325553b          	divuw	a0,a0,s2
    800058d4:	fcf772e3          	bgeu	a4,a5,80005898 <_Z8printIntiii+0x64>
    if(neg)
    800058d8:	00058c63          	beqz	a1,800058f0 <_Z8printIntiii+0xbc>
        buf[i++] = '-';
    800058dc:	fd040793          	addi	a5,s0,-48
    800058e0:	009784b3          	add	s1,a5,s1
    800058e4:	02d00793          	li	a5,45
    800058e8:	fef48823          	sb	a5,-16(s1)
    800058ec:	0026049b          	addiw	s1,a2,2

    while(--i >= 0)
    800058f0:	fff4849b          	addiw	s1,s1,-1
    800058f4:	0204c463          	bltz	s1,8000591c <_Z8printIntiii+0xe8>
        putc(buf[i]);
    800058f8:	fd040793          	addi	a5,s0,-48
    800058fc:	009787b3          	add	a5,a5,s1
    80005900:	ff07c503          	lbu	a0,-16(a5)
    80005904:	ffffc097          	auipc	ra,0xffffc
    80005908:	010080e7          	jalr	16(ra) # 80001914 <_Z4putcc>
    8000590c:	fe5ff06f          	j	800058f0 <_Z8printIntiii+0xbc>
        x = -xx;
    80005910:	4090053b          	negw	a0,s1
        neg = 1;
    80005914:	00100593          	li	a1,1
        x = -xx;
    80005918:	f7dff06f          	j	80005894 <_Z8printIntiii+0x60>

    UNLOCK();
    8000591c:	00000613          	li	a2,0
    80005920:	00100593          	li	a1,1
    80005924:	00006517          	auipc	a0,0x6
    80005928:	58c50513          	addi	a0,a0,1420 # 8000beb0 <lockPrint>
    8000592c:	ffffc097          	auipc	ra,0xffffc
    80005930:	84c080e7          	jalr	-1972(ra) # 80001178 <copy_and_swap>
    80005934:	fe0514e3          	bnez	a0,8000591c <_Z8printIntiii+0xe8>
    80005938:	03813083          	ld	ra,56(sp)
    8000593c:	03013403          	ld	s0,48(sp)
    80005940:	02813483          	ld	s1,40(sp)
    80005944:	02013903          	ld	s2,32(sp)
    80005948:	01813983          	ld	s3,24(sp)
    8000594c:	04010113          	addi	sp,sp,64
    80005950:	00008067          	ret

0000000080005954 <_ZN9BufferCPPC1Ei>:
#include "buffer_CPP_API.hpp"

BufferCPP::BufferCPP(int _cap) : cap(_cap + 1), head(0), tail(0) {
    80005954:	fd010113          	addi	sp,sp,-48
    80005958:	02113423          	sd	ra,40(sp)
    8000595c:	02813023          	sd	s0,32(sp)
    80005960:	00913c23          	sd	s1,24(sp)
    80005964:	01213823          	sd	s2,16(sp)
    80005968:	01313423          	sd	s3,8(sp)
    8000596c:	03010413          	addi	s0,sp,48
    80005970:	00050493          	mv	s1,a0
    80005974:	00058913          	mv	s2,a1
    80005978:	0015879b          	addiw	a5,a1,1
    8000597c:	0007851b          	sext.w	a0,a5
    80005980:	00f4a023          	sw	a5,0(s1)
    80005984:	0004a823          	sw	zero,16(s1)
    80005988:	0004aa23          	sw	zero,20(s1)
    buffer = (int *)mem_alloc(sizeof(int) * cap);
    8000598c:	00251513          	slli	a0,a0,0x2
    80005990:	ffffc097          	auipc	ra,0xffffc
    80005994:	c74080e7          	jalr	-908(ra) # 80001604 <_Z9mem_allocm>
    80005998:	00a4b423          	sd	a0,8(s1)
    itemAvailable = new Semaphore(0);
    8000599c:	01000513          	li	a0,16
    800059a0:	ffffc097          	auipc	ra,0xffffc
    800059a4:	768080e7          	jalr	1896(ra) # 80002108 <_Znwm>
    800059a8:	00050993          	mv	s3,a0
    800059ac:	00000593          	li	a1,0
    800059b0:	ffffd097          	auipc	ra,0xffffd
    800059b4:	9b0080e7          	jalr	-1616(ra) # 80002360 <_ZN9SemaphoreC1Ej>
    800059b8:	0334b023          	sd	s3,32(s1)
    spaceAvailable = new Semaphore(_cap);
    800059bc:	01000513          	li	a0,16
    800059c0:	ffffc097          	auipc	ra,0xffffc
    800059c4:	748080e7          	jalr	1864(ra) # 80002108 <_Znwm>
    800059c8:	00050993          	mv	s3,a0
    800059cc:	00090593          	mv	a1,s2
    800059d0:	ffffd097          	auipc	ra,0xffffd
    800059d4:	990080e7          	jalr	-1648(ra) # 80002360 <_ZN9SemaphoreC1Ej>
    800059d8:	0134bc23          	sd	s3,24(s1)
    mutexHead = new Semaphore(1);
    800059dc:	01000513          	li	a0,16
    800059e0:	ffffc097          	auipc	ra,0xffffc
    800059e4:	728080e7          	jalr	1832(ra) # 80002108 <_Znwm>
    800059e8:	00050913          	mv	s2,a0
    800059ec:	00100593          	li	a1,1
    800059f0:	ffffd097          	auipc	ra,0xffffd
    800059f4:	970080e7          	jalr	-1680(ra) # 80002360 <_ZN9SemaphoreC1Ej>
    800059f8:	0324b423          	sd	s2,40(s1)
    mutexTail = new Semaphore(1);
    800059fc:	01000513          	li	a0,16
    80005a00:	ffffc097          	auipc	ra,0xffffc
    80005a04:	708080e7          	jalr	1800(ra) # 80002108 <_Znwm>
    80005a08:	00050913          	mv	s2,a0
    80005a0c:	00100593          	li	a1,1
    80005a10:	ffffd097          	auipc	ra,0xffffd
    80005a14:	950080e7          	jalr	-1712(ra) # 80002360 <_ZN9SemaphoreC1Ej>
    80005a18:	0324b823          	sd	s2,48(s1)
}
    80005a1c:	02813083          	ld	ra,40(sp)
    80005a20:	02013403          	ld	s0,32(sp)
    80005a24:	01813483          	ld	s1,24(sp)
    80005a28:	01013903          	ld	s2,16(sp)
    80005a2c:	00813983          	ld	s3,8(sp)
    80005a30:	03010113          	addi	sp,sp,48
    80005a34:	00008067          	ret
    80005a38:	00050493          	mv	s1,a0
    itemAvailable = new Semaphore(0);
    80005a3c:	00098513          	mv	a0,s3
    80005a40:	ffffc097          	auipc	ra,0xffffc
    80005a44:	6f0080e7          	jalr	1776(ra) # 80002130 <_ZdlPv>
    80005a48:	00048513          	mv	a0,s1
    80005a4c:	00007097          	auipc	ra,0x7
    80005a50:	53c080e7          	jalr	1340(ra) # 8000cf88 <_Unwind_Resume>
    80005a54:	00050493          	mv	s1,a0
    spaceAvailable = new Semaphore(_cap);
    80005a58:	00098513          	mv	a0,s3
    80005a5c:	ffffc097          	auipc	ra,0xffffc
    80005a60:	6d4080e7          	jalr	1748(ra) # 80002130 <_ZdlPv>
    80005a64:	00048513          	mv	a0,s1
    80005a68:	00007097          	auipc	ra,0x7
    80005a6c:	520080e7          	jalr	1312(ra) # 8000cf88 <_Unwind_Resume>
    80005a70:	00050493          	mv	s1,a0
    mutexHead = new Semaphore(1);
    80005a74:	00090513          	mv	a0,s2
    80005a78:	ffffc097          	auipc	ra,0xffffc
    80005a7c:	6b8080e7          	jalr	1720(ra) # 80002130 <_ZdlPv>
    80005a80:	00048513          	mv	a0,s1
    80005a84:	00007097          	auipc	ra,0x7
    80005a88:	504080e7          	jalr	1284(ra) # 8000cf88 <_Unwind_Resume>
    80005a8c:	00050493          	mv	s1,a0
    mutexTail = new Semaphore(1);
    80005a90:	00090513          	mv	a0,s2
    80005a94:	ffffc097          	auipc	ra,0xffffc
    80005a98:	69c080e7          	jalr	1692(ra) # 80002130 <_ZdlPv>
    80005a9c:	00048513          	mv	a0,s1
    80005aa0:	00007097          	auipc	ra,0x7
    80005aa4:	4e8080e7          	jalr	1256(ra) # 8000cf88 <_Unwind_Resume>

0000000080005aa8 <_ZN9BufferCPP3putEi>:
    delete mutexTail;
    delete mutexHead;

}

void BufferCPP::put(int val) {
    80005aa8:	fe010113          	addi	sp,sp,-32
    80005aac:	00113c23          	sd	ra,24(sp)
    80005ab0:	00813823          	sd	s0,16(sp)
    80005ab4:	00913423          	sd	s1,8(sp)
    80005ab8:	01213023          	sd	s2,0(sp)
    80005abc:	02010413          	addi	s0,sp,32
    80005ac0:	00050493          	mv	s1,a0
    80005ac4:	00058913          	mv	s2,a1
    spaceAvailable->wait();
    80005ac8:	01853503          	ld	a0,24(a0)
    80005acc:	ffffd097          	auipc	ra,0xffffd
    80005ad0:	8d0080e7          	jalr	-1840(ra) # 8000239c <_ZN9Semaphore4waitEv>

    mutexTail->wait();
    80005ad4:	0304b503          	ld	a0,48(s1)
    80005ad8:	ffffd097          	auipc	ra,0xffffd
    80005adc:	8c4080e7          	jalr	-1852(ra) # 8000239c <_ZN9Semaphore4waitEv>
    buffer[tail] = val;
    80005ae0:	0084b783          	ld	a5,8(s1)
    80005ae4:	0144a703          	lw	a4,20(s1)
    80005ae8:	00271713          	slli	a4,a4,0x2
    80005aec:	00e787b3          	add	a5,a5,a4
    80005af0:	0127a023          	sw	s2,0(a5)
    tail = (tail + 1) % cap;
    80005af4:	0144a783          	lw	a5,20(s1)
    80005af8:	0017879b          	addiw	a5,a5,1
    80005afc:	0004a703          	lw	a4,0(s1)
    80005b00:	02e7e7bb          	remw	a5,a5,a4
    80005b04:	00f4aa23          	sw	a5,20(s1)
    mutexTail->signal();
    80005b08:	0304b503          	ld	a0,48(s1)
    80005b0c:	ffffd097          	auipc	ra,0xffffd
    80005b10:	8bc080e7          	jalr	-1860(ra) # 800023c8 <_ZN9Semaphore6signalEv>

    itemAvailable->signal();
    80005b14:	0204b503          	ld	a0,32(s1)
    80005b18:	ffffd097          	auipc	ra,0xffffd
    80005b1c:	8b0080e7          	jalr	-1872(ra) # 800023c8 <_ZN9Semaphore6signalEv>

}
    80005b20:	01813083          	ld	ra,24(sp)
    80005b24:	01013403          	ld	s0,16(sp)
    80005b28:	00813483          	ld	s1,8(sp)
    80005b2c:	00013903          	ld	s2,0(sp)
    80005b30:	02010113          	addi	sp,sp,32
    80005b34:	00008067          	ret

0000000080005b38 <_ZN9BufferCPP3getEv>:

int BufferCPP::get() {
    80005b38:	fe010113          	addi	sp,sp,-32
    80005b3c:	00113c23          	sd	ra,24(sp)
    80005b40:	00813823          	sd	s0,16(sp)
    80005b44:	00913423          	sd	s1,8(sp)
    80005b48:	01213023          	sd	s2,0(sp)
    80005b4c:	02010413          	addi	s0,sp,32
    80005b50:	00050493          	mv	s1,a0
    itemAvailable->wait();
    80005b54:	02053503          	ld	a0,32(a0)
    80005b58:	ffffd097          	auipc	ra,0xffffd
    80005b5c:	844080e7          	jalr	-1980(ra) # 8000239c <_ZN9Semaphore4waitEv>

    mutexHead->wait();
    80005b60:	0284b503          	ld	a0,40(s1)
    80005b64:	ffffd097          	auipc	ra,0xffffd
    80005b68:	838080e7          	jalr	-1992(ra) # 8000239c <_ZN9Semaphore4waitEv>

    int ret = buffer[head];
    80005b6c:	0084b703          	ld	a4,8(s1)
    80005b70:	0104a783          	lw	a5,16(s1)
    80005b74:	00279693          	slli	a3,a5,0x2
    80005b78:	00d70733          	add	a4,a4,a3
    80005b7c:	00072903          	lw	s2,0(a4)
    head = (head + 1) % cap;
    80005b80:	0017879b          	addiw	a5,a5,1
    80005b84:	0004a703          	lw	a4,0(s1)
    80005b88:	02e7e7bb          	remw	a5,a5,a4
    80005b8c:	00f4a823          	sw	a5,16(s1)
    mutexHead->signal();
    80005b90:	0284b503          	ld	a0,40(s1)
    80005b94:	ffffd097          	auipc	ra,0xffffd
    80005b98:	834080e7          	jalr	-1996(ra) # 800023c8 <_ZN9Semaphore6signalEv>

    spaceAvailable->signal();
    80005b9c:	0184b503          	ld	a0,24(s1)
    80005ba0:	ffffd097          	auipc	ra,0xffffd
    80005ba4:	828080e7          	jalr	-2008(ra) # 800023c8 <_ZN9Semaphore6signalEv>

    return ret;
}
    80005ba8:	00090513          	mv	a0,s2
    80005bac:	01813083          	ld	ra,24(sp)
    80005bb0:	01013403          	ld	s0,16(sp)
    80005bb4:	00813483          	ld	s1,8(sp)
    80005bb8:	00013903          	ld	s2,0(sp)
    80005bbc:	02010113          	addi	sp,sp,32
    80005bc0:	00008067          	ret

0000000080005bc4 <_ZN9BufferCPP6getCntEv>:

int BufferCPP::getCnt() {
    80005bc4:	fe010113          	addi	sp,sp,-32
    80005bc8:	00113c23          	sd	ra,24(sp)
    80005bcc:	00813823          	sd	s0,16(sp)
    80005bd0:	00913423          	sd	s1,8(sp)
    80005bd4:	01213023          	sd	s2,0(sp)
    80005bd8:	02010413          	addi	s0,sp,32
    80005bdc:	00050493          	mv	s1,a0
    int ret;

    mutexHead->wait();
    80005be0:	02853503          	ld	a0,40(a0)
    80005be4:	ffffc097          	auipc	ra,0xffffc
    80005be8:	7b8080e7          	jalr	1976(ra) # 8000239c <_ZN9Semaphore4waitEv>
    mutexTail->wait();
    80005bec:	0304b503          	ld	a0,48(s1)
    80005bf0:	ffffc097          	auipc	ra,0xffffc
    80005bf4:	7ac080e7          	jalr	1964(ra) # 8000239c <_ZN9Semaphore4waitEv>

    if (tail >= head) {
    80005bf8:	0144a783          	lw	a5,20(s1)
    80005bfc:	0104a903          	lw	s2,16(s1)
    80005c00:	0327ce63          	blt	a5,s2,80005c3c <_ZN9BufferCPP6getCntEv+0x78>
        ret = tail - head;
    80005c04:	4127893b          	subw	s2,a5,s2
    } else {
        ret = cap - head + tail;
    }

    mutexTail->signal();
    80005c08:	0304b503          	ld	a0,48(s1)
    80005c0c:	ffffc097          	auipc	ra,0xffffc
    80005c10:	7bc080e7          	jalr	1980(ra) # 800023c8 <_ZN9Semaphore6signalEv>
    mutexHead->signal();
    80005c14:	0284b503          	ld	a0,40(s1)
    80005c18:	ffffc097          	auipc	ra,0xffffc
    80005c1c:	7b0080e7          	jalr	1968(ra) # 800023c8 <_ZN9Semaphore6signalEv>

    return ret;
}
    80005c20:	00090513          	mv	a0,s2
    80005c24:	01813083          	ld	ra,24(sp)
    80005c28:	01013403          	ld	s0,16(sp)
    80005c2c:	00813483          	ld	s1,8(sp)
    80005c30:	00013903          	ld	s2,0(sp)
    80005c34:	02010113          	addi	sp,sp,32
    80005c38:	00008067          	ret
        ret = cap - head + tail;
    80005c3c:	0004a703          	lw	a4,0(s1)
    80005c40:	4127093b          	subw	s2,a4,s2
    80005c44:	00f9093b          	addw	s2,s2,a5
    80005c48:	fc1ff06f          	j	80005c08 <_ZN9BufferCPP6getCntEv+0x44>

0000000080005c4c <_ZN9BufferCPPD1Ev>:
BufferCPP::~BufferCPP() {
    80005c4c:	fe010113          	addi	sp,sp,-32
    80005c50:	00113c23          	sd	ra,24(sp)
    80005c54:	00813823          	sd	s0,16(sp)
    80005c58:	00913423          	sd	s1,8(sp)
    80005c5c:	02010413          	addi	s0,sp,32
    80005c60:	00050493          	mv	s1,a0
    Console::putc('\n');
    80005c64:	00a00513          	li	a0,10
    80005c68:	ffffc097          	auipc	ra,0xffffc
    80005c6c:	580080e7          	jalr	1408(ra) # 800021e8 <_ZN7Console4putcEc>
    printString("Buffer deleted!\n");
    80005c70:	00003517          	auipc	a0,0x3
    80005c74:	6a050513          	addi	a0,a0,1696 # 80009310 <CONSOLE_STATUS+0x300>
    80005c78:	00000097          	auipc	ra,0x0
    80005c7c:	a0c080e7          	jalr	-1524(ra) # 80005684 <_Z11printStringPKc>
    while (getCnt()) {
    80005c80:	00048513          	mv	a0,s1
    80005c84:	00000097          	auipc	ra,0x0
    80005c88:	f40080e7          	jalr	-192(ra) # 80005bc4 <_ZN9BufferCPP6getCntEv>
    80005c8c:	02050c63          	beqz	a0,80005cc4 <_ZN9BufferCPPD1Ev+0x78>
        char ch = buffer[head];
    80005c90:	0084b783          	ld	a5,8(s1)
    80005c94:	0104a703          	lw	a4,16(s1)
    80005c98:	00271713          	slli	a4,a4,0x2
    80005c9c:	00e787b3          	add	a5,a5,a4
        Console::putc(ch);
    80005ca0:	0007c503          	lbu	a0,0(a5)
    80005ca4:	ffffc097          	auipc	ra,0xffffc
    80005ca8:	544080e7          	jalr	1348(ra) # 800021e8 <_ZN7Console4putcEc>
        head = (head + 1) % cap;
    80005cac:	0104a783          	lw	a5,16(s1)
    80005cb0:	0017879b          	addiw	a5,a5,1
    80005cb4:	0004a703          	lw	a4,0(s1)
    80005cb8:	02e7e7bb          	remw	a5,a5,a4
    80005cbc:	00f4a823          	sw	a5,16(s1)
    while (getCnt()) {
    80005cc0:	fc1ff06f          	j	80005c80 <_ZN9BufferCPPD1Ev+0x34>
    Console::putc('!');
    80005cc4:	02100513          	li	a0,33
    80005cc8:	ffffc097          	auipc	ra,0xffffc
    80005ccc:	520080e7          	jalr	1312(ra) # 800021e8 <_ZN7Console4putcEc>
    Console::putc('\n');
    80005cd0:	00a00513          	li	a0,10
    80005cd4:	ffffc097          	auipc	ra,0xffffc
    80005cd8:	514080e7          	jalr	1300(ra) # 800021e8 <_ZN7Console4putcEc>
    mem_free(buffer);
    80005cdc:	0084b503          	ld	a0,8(s1)
    80005ce0:	ffffc097          	auipc	ra,0xffffc
    80005ce4:	958080e7          	jalr	-1704(ra) # 80001638 <_Z8mem_freePv>
    delete itemAvailable;
    80005ce8:	0204b503          	ld	a0,32(s1)
    80005cec:	00050863          	beqz	a0,80005cfc <_ZN9BufferCPPD1Ev+0xb0>
    80005cf0:	00053783          	ld	a5,0(a0)
    80005cf4:	0087b783          	ld	a5,8(a5)
    80005cf8:	000780e7          	jalr	a5
    delete spaceAvailable;
    80005cfc:	0184b503          	ld	a0,24(s1)
    80005d00:	00050863          	beqz	a0,80005d10 <_ZN9BufferCPPD1Ev+0xc4>
    80005d04:	00053783          	ld	a5,0(a0)
    80005d08:	0087b783          	ld	a5,8(a5)
    80005d0c:	000780e7          	jalr	a5
    delete mutexTail;
    80005d10:	0304b503          	ld	a0,48(s1)
    80005d14:	00050863          	beqz	a0,80005d24 <_ZN9BufferCPPD1Ev+0xd8>
    80005d18:	00053783          	ld	a5,0(a0)
    80005d1c:	0087b783          	ld	a5,8(a5)
    80005d20:	000780e7          	jalr	a5
    delete mutexHead;
    80005d24:	0284b503          	ld	a0,40(s1)
    80005d28:	00050863          	beqz	a0,80005d38 <_ZN9BufferCPPD1Ev+0xec>
    80005d2c:	00053783          	ld	a5,0(a0)
    80005d30:	0087b783          	ld	a5,8(a5)
    80005d34:	000780e7          	jalr	a5
}
    80005d38:	01813083          	ld	ra,24(sp)
    80005d3c:	01013403          	ld	s0,16(sp)
    80005d40:	00813483          	ld	s1,8(sp)
    80005d44:	02010113          	addi	sp,sp,32
    80005d48:	00008067          	ret

0000000080005d4c <_Z8userMainv>:
#include "../test/ConsumerProducer_CPP_API_test.hpp"
#include "System_Mode_test.hpp"

#endif

void userMain() {
    80005d4c:	fe010113          	addi	sp,sp,-32
    80005d50:	00113c23          	sd	ra,24(sp)
    80005d54:	00813823          	sd	s0,16(sp)
    80005d58:	00913423          	sd	s1,8(sp)
    80005d5c:	02010413          	addi	s0,sp,32
    printString("Unesite broj testa? [1-7]\n");
    80005d60:	00003517          	auipc	a0,0x3
    80005d64:	5c850513          	addi	a0,a0,1480 # 80009328 <CONSOLE_STATUS+0x318>
    80005d68:	00000097          	auipc	ra,0x0
    80005d6c:	91c080e7          	jalr	-1764(ra) # 80005684 <_Z11printStringPKc>
    int test = getc() - '0';
    80005d70:	ffffc097          	auipc	ra,0xffffc
    80005d74:	bc8080e7          	jalr	-1080(ra) # 80001938 <_Z4getcv>
    80005d78:	fd05049b          	addiw	s1,a0,-48
    getc(); // Enter posle broja
    80005d7c:	ffffc097          	auipc	ra,0xffffc
    80005d80:	bbc080e7          	jalr	-1092(ra) # 80001938 <_Z4getcv>
            printString("Nije navedeno da je zadatak 4 implementiran\n");
            return;
        }
    }

    switch (test) {
    80005d84:	00700793          	li	a5,7
    80005d88:	1097e263          	bltu	a5,s1,80005e8c <_Z8userMainv+0x140>
    80005d8c:	00249493          	slli	s1,s1,0x2
    80005d90:	00003717          	auipc	a4,0x3
    80005d94:	7f070713          	addi	a4,a4,2032 # 80009580 <CONSOLE_STATUS+0x570>
    80005d98:	00e484b3          	add	s1,s1,a4
    80005d9c:	0004a783          	lw	a5,0(s1)
    80005da0:	00e787b3          	add	a5,a5,a4
    80005da4:	00078067          	jr	a5
        case 1:
#if LEVEL_2_IMPLEMENTED == 1
            Threads_C_API_test();
    80005da8:	fffff097          	auipc	ra,0xfffff
    80005dac:	f54080e7          	jalr	-172(ra) # 80004cfc <_Z18Threads_C_API_testv>
            printString("TEST 1 (zadatak 2, niti C API i sinhrona promena konteksta)\n");
    80005db0:	00003517          	auipc	a0,0x3
    80005db4:	59850513          	addi	a0,a0,1432 # 80009348 <CONSOLE_STATUS+0x338>
    80005db8:	00000097          	auipc	ra,0x0
    80005dbc:	8cc080e7          	jalr	-1844(ra) # 80005684 <_Z11printStringPKc>
#endif
            break;
        default:
            printString("Niste uneli odgovarajuci broj za test\n");
    }
    80005dc0:	01813083          	ld	ra,24(sp)
    80005dc4:	01013403          	ld	s0,16(sp)
    80005dc8:	00813483          	ld	s1,8(sp)
    80005dcc:	02010113          	addi	sp,sp,32
    80005dd0:	00008067          	ret
            Threads_CPP_API_test();
    80005dd4:	ffffe097          	auipc	ra,0xffffe
    80005dd8:	e08080e7          	jalr	-504(ra) # 80003bdc <_Z20Threads_CPP_API_testv>
            printString("TEST 2 (zadatak 2., niti CPP API i sinhrona promena konteksta)\n");
    80005ddc:	00003517          	auipc	a0,0x3
    80005de0:	5ac50513          	addi	a0,a0,1452 # 80009388 <CONSOLE_STATUS+0x378>
    80005de4:	00000097          	auipc	ra,0x0
    80005de8:	8a0080e7          	jalr	-1888(ra) # 80005684 <_Z11printStringPKc>
            break;
    80005dec:	fd5ff06f          	j	80005dc0 <_Z8userMainv+0x74>
            producerConsumer_C_API();
    80005df0:	ffffd097          	auipc	ra,0xffffd
    80005df4:	640080e7          	jalr	1600(ra) # 80003430 <_Z22producerConsumer_C_APIv>
            printString("TEST 3 (zadatak 3., kompletan C API sa semaforima, sinhrona promena konteksta)\n");
    80005df8:	00003517          	auipc	a0,0x3
    80005dfc:	5d050513          	addi	a0,a0,1488 # 800093c8 <CONSOLE_STATUS+0x3b8>
    80005e00:	00000097          	auipc	ra,0x0
    80005e04:	884080e7          	jalr	-1916(ra) # 80005684 <_Z11printStringPKc>
            break;
    80005e08:	fb9ff06f          	j	80005dc0 <_Z8userMainv+0x74>
            producerConsumer_CPP_Sync_API();
    80005e0c:	fffff097          	auipc	ra,0xfffff
    80005e10:	234080e7          	jalr	564(ra) # 80005040 <_Z29producerConsumer_CPP_Sync_APIv>
            printString("TEST 4 (zadatak 3., kompletan CPP API sa semaforima, sinhrona promena konteksta)\n");
    80005e14:	00003517          	auipc	a0,0x3
    80005e18:	60450513          	addi	a0,a0,1540 # 80009418 <CONSOLE_STATUS+0x408>
    80005e1c:	00000097          	auipc	ra,0x0
    80005e20:	868080e7          	jalr	-1944(ra) # 80005684 <_Z11printStringPKc>
            break;
    80005e24:	f9dff06f          	j	80005dc0 <_Z8userMainv+0x74>
            testSleeping();
    80005e28:	00000097          	auipc	ra,0x0
    80005e2c:	11c080e7          	jalr	284(ra) # 80005f44 <_Z12testSleepingv>
            printString("TEST 5 (zadatak 4., thread_sleep test C API)\n");
    80005e30:	00003517          	auipc	a0,0x3
    80005e34:	64050513          	addi	a0,a0,1600 # 80009470 <CONSOLE_STATUS+0x460>
    80005e38:	00000097          	auipc	ra,0x0
    80005e3c:	84c080e7          	jalr	-1972(ra) # 80005684 <_Z11printStringPKc>
            break;
    80005e40:	f81ff06f          	j	80005dc0 <_Z8userMainv+0x74>
            testConsumerProducer();
    80005e44:	ffffe097          	auipc	ra,0xffffe
    80005e48:	258080e7          	jalr	600(ra) # 8000409c <_Z20testConsumerProducerv>
            printString("TEST 6 (zadatak 4. CPP API i asinhrona promena konteksta)\n");
    80005e4c:	00003517          	auipc	a0,0x3
    80005e50:	65450513          	addi	a0,a0,1620 # 800094a0 <CONSOLE_STATUS+0x490>
    80005e54:	00000097          	auipc	ra,0x0
    80005e58:	830080e7          	jalr	-2000(ra) # 80005684 <_Z11printStringPKc>
            break;
    80005e5c:	f65ff06f          	j	80005dc0 <_Z8userMainv+0x74>
            System_Mode_test();
    80005e60:	00000097          	auipc	ra,0x0
    80005e64:	658080e7          	jalr	1624(ra) # 800064b8 <_Z16System_Mode_testv>
            printString("Test se nije uspesno zavrsio\n");
    80005e68:	00003517          	auipc	a0,0x3
    80005e6c:	67850513          	addi	a0,a0,1656 # 800094e0 <CONSOLE_STATUS+0x4d0>
    80005e70:	00000097          	auipc	ra,0x0
    80005e74:	814080e7          	jalr	-2028(ra) # 80005684 <_Z11printStringPKc>
            printString("TEST 7 (zadatak 2., testiranje da li se korisnicki kod izvrsava u korisnickom rezimu)\n");
    80005e78:	00003517          	auipc	a0,0x3
    80005e7c:	68850513          	addi	a0,a0,1672 # 80009500 <CONSOLE_STATUS+0x4f0>
    80005e80:	00000097          	auipc	ra,0x0
    80005e84:	804080e7          	jalr	-2044(ra) # 80005684 <_Z11printStringPKc>
            break;
    80005e88:	f39ff06f          	j	80005dc0 <_Z8userMainv+0x74>
            printString("Niste uneli odgovarajuci broj za test\n");
    80005e8c:	00003517          	auipc	a0,0x3
    80005e90:	6cc50513          	addi	a0,a0,1740 # 80009558 <CONSOLE_STATUS+0x548>
    80005e94:	fffff097          	auipc	ra,0xfffff
    80005e98:	7f0080e7          	jalr	2032(ra) # 80005684 <_Z11printStringPKc>
    80005e9c:	f25ff06f          	j	80005dc0 <_Z8userMainv+0x74>

0000000080005ea0 <_ZL9sleepyRunPv>:

#include "printing.hpp"

static volatile bool finished[2];

static void sleepyRun(void *arg) {
    80005ea0:	fe010113          	addi	sp,sp,-32
    80005ea4:	00113c23          	sd	ra,24(sp)
    80005ea8:	00813823          	sd	s0,16(sp)
    80005eac:	00913423          	sd	s1,8(sp)
    80005eb0:	01213023          	sd	s2,0(sp)
    80005eb4:	02010413          	addi	s0,sp,32
    time_t sleep_time = *((time_t *) arg);
    80005eb8:	00053903          	ld	s2,0(a0)
    int i = 6;
    80005ebc:	00600493          	li	s1,6
    while (--i > 0) {
    80005ec0:	fff4849b          	addiw	s1,s1,-1
    80005ec4:	04905463          	blez	s1,80005f0c <_ZL9sleepyRunPv+0x6c>

        printString("Hello ");
    80005ec8:	00003517          	auipc	a0,0x3
    80005ecc:	6d850513          	addi	a0,a0,1752 # 800095a0 <CONSOLE_STATUS+0x590>
    80005ed0:	fffff097          	auipc	ra,0xfffff
    80005ed4:	7b4080e7          	jalr	1972(ra) # 80005684 <_Z11printStringPKc>
        printInt(sleep_time);
    80005ed8:	00000613          	li	a2,0
    80005edc:	00a00593          	li	a1,10
    80005ee0:	0009051b          	sext.w	a0,s2
    80005ee4:	00000097          	auipc	ra,0x0
    80005ee8:	950080e7          	jalr	-1712(ra) # 80005834 <_Z8printIntiii>
        printString(" !\n");
    80005eec:	00003517          	auipc	a0,0x3
    80005ef0:	6bc50513          	addi	a0,a0,1724 # 800095a8 <CONSOLE_STATUS+0x598>
    80005ef4:	fffff097          	auipc	ra,0xfffff
    80005ef8:	790080e7          	jalr	1936(ra) # 80005684 <_Z11printStringPKc>
        time_sleep(sleep_time);
    80005efc:	00090513          	mv	a0,s2
    80005f00:	ffffc097          	auipc	ra,0xffffc
    80005f04:	9ec080e7          	jalr	-1556(ra) # 800018ec <_Z10time_sleepm>
    while (--i > 0) {
    80005f08:	fb9ff06f          	j	80005ec0 <_ZL9sleepyRunPv+0x20>
    }
    finished[sleep_time/10-1] = true;
    80005f0c:	00a00793          	li	a5,10
    80005f10:	02f95933          	divu	s2,s2,a5
    80005f14:	fff90913          	addi	s2,s2,-1
    80005f18:	00006797          	auipc	a5,0x6
    80005f1c:	fa078793          	addi	a5,a5,-96 # 8000beb8 <_ZL8finished>
    80005f20:	01278933          	add	s2,a5,s2
    80005f24:	00100793          	li	a5,1
    80005f28:	00f90023          	sb	a5,0(s2)
}
    80005f2c:	01813083          	ld	ra,24(sp)
    80005f30:	01013403          	ld	s0,16(sp)
    80005f34:	00813483          	ld	s1,8(sp)
    80005f38:	00013903          	ld	s2,0(sp)
    80005f3c:	02010113          	addi	sp,sp,32
    80005f40:	00008067          	ret

0000000080005f44 <_Z12testSleepingv>:

void testSleeping() {
    80005f44:	fc010113          	addi	sp,sp,-64
    80005f48:	02113c23          	sd	ra,56(sp)
    80005f4c:	02813823          	sd	s0,48(sp)
    80005f50:	02913423          	sd	s1,40(sp)
    80005f54:	04010413          	addi	s0,sp,64
    const int sleepy_thread_count = 2;
    time_t sleep_times[sleepy_thread_count] = {10, 20};
    80005f58:	00a00793          	li	a5,10
    80005f5c:	fcf43823          	sd	a5,-48(s0)
    80005f60:	01400793          	li	a5,20
    80005f64:	fcf43c23          	sd	a5,-40(s0)
    thread_t sleepyThread[sleepy_thread_count];

    for (int i = 0; i < sleepy_thread_count; i++) {
    80005f68:	00000493          	li	s1,0
    80005f6c:	02c0006f          	j	80005f98 <_Z12testSleepingv+0x54>
        thread_create(&sleepyThread[i], sleepyRun, sleep_times + i);
    80005f70:	00349793          	slli	a5,s1,0x3
    80005f74:	fd040613          	addi	a2,s0,-48
    80005f78:	00f60633          	add	a2,a2,a5
    80005f7c:	00000597          	auipc	a1,0x0
    80005f80:	f2458593          	addi	a1,a1,-220 # 80005ea0 <_ZL9sleepyRunPv>
    80005f84:	fc040513          	addi	a0,s0,-64
    80005f88:	00f50533          	add	a0,a0,a5
    80005f8c:	ffffb097          	auipc	ra,0xffffb
    80005f90:	6e0080e7          	jalr	1760(ra) # 8000166c <_Z13thread_createPP7_threadPFvPvES2_>
    for (int i = 0; i < sleepy_thread_count; i++) {
    80005f94:	0014849b          	addiw	s1,s1,1
    80005f98:	00100793          	li	a5,1
    80005f9c:	fc97dae3          	bge	a5,s1,80005f70 <_Z12testSleepingv+0x2c>
    }

    while (!(finished[0] && finished[1])) {}
    80005fa0:	00006797          	auipc	a5,0x6
    80005fa4:	f187c783          	lbu	a5,-232(a5) # 8000beb8 <_ZL8finished>
    80005fa8:	fe078ce3          	beqz	a5,80005fa0 <_Z12testSleepingv+0x5c>
    80005fac:	00006797          	auipc	a5,0x6
    80005fb0:	f0d7c783          	lbu	a5,-243(a5) # 8000beb9 <_ZL8finished+0x1>
    80005fb4:	fe0786e3          	beqz	a5,80005fa0 <_Z12testSleepingv+0x5c>
}
    80005fb8:	03813083          	ld	ra,56(sp)
    80005fbc:	03013403          	ld	s0,48(sp)
    80005fc0:	02813483          	ld	s1,40(sp)
    80005fc4:	04010113          	addi	sp,sp,64
    80005fc8:	00008067          	ret

0000000080005fcc <_ZL9fibonaccim>:
static volatile bool finishedA = false;
static volatile bool finishedB = false;
static volatile bool finishedC = false;
static volatile bool finishedD = false;

static uint64 fibonacci(uint64 n) {
    80005fcc:	fe010113          	addi	sp,sp,-32
    80005fd0:	00113c23          	sd	ra,24(sp)
    80005fd4:	00813823          	sd	s0,16(sp)
    80005fd8:	00913423          	sd	s1,8(sp)
    80005fdc:	01213023          	sd	s2,0(sp)
    80005fe0:	02010413          	addi	s0,sp,32
    80005fe4:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    80005fe8:	00100793          	li	a5,1
    80005fec:	02a7f863          	bgeu	a5,a0,8000601c <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { thread_dispatch(); }
    80005ff0:	00a00793          	li	a5,10
    80005ff4:	02f577b3          	remu	a5,a0,a5
    80005ff8:	02078e63          	beqz	a5,80006034 <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    80005ffc:	fff48513          	addi	a0,s1,-1
    80006000:	00000097          	auipc	ra,0x0
    80006004:	fcc080e7          	jalr	-52(ra) # 80005fcc <_ZL9fibonaccim>
    80006008:	00050913          	mv	s2,a0
    8000600c:	ffe48513          	addi	a0,s1,-2
    80006010:	00000097          	auipc	ra,0x0
    80006014:	fbc080e7          	jalr	-68(ra) # 80005fcc <_ZL9fibonaccim>
    80006018:	00a90533          	add	a0,s2,a0
}
    8000601c:	01813083          	ld	ra,24(sp)
    80006020:	01013403          	ld	s0,16(sp)
    80006024:	00813483          	ld	s1,8(sp)
    80006028:	00013903          	ld	s2,0(sp)
    8000602c:	02010113          	addi	sp,sp,32
    80006030:	00008067          	ret
    if (n % 10 == 0) { thread_dispatch(); }
    80006034:	ffffb097          	auipc	ra,0xffffb
    80006038:	6f0080e7          	jalr	1776(ra) # 80001724 <_Z15thread_dispatchv>
    8000603c:	fc1ff06f          	j	80005ffc <_ZL9fibonaccim+0x30>

0000000080006040 <_ZL11workerBodyDPv>:
    printString("A finished!\n");
    finishedC = true;
    thread_dispatch();
}

static void workerBodyD(void* arg) {
    80006040:	fe010113          	addi	sp,sp,-32
    80006044:	00113c23          	sd	ra,24(sp)
    80006048:	00813823          	sd	s0,16(sp)
    8000604c:	00913423          	sd	s1,8(sp)
    80006050:	01213023          	sd	s2,0(sp)
    80006054:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    80006058:	00a00493          	li	s1,10
    8000605c:	0400006f          	j	8000609c <_ZL11workerBodyDPv+0x5c>
    for (; i < 13; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80006060:	00003517          	auipc	a0,0x3
    80006064:	21850513          	addi	a0,a0,536 # 80009278 <CONSOLE_STATUS+0x268>
    80006068:	fffff097          	auipc	ra,0xfffff
    8000606c:	61c080e7          	jalr	1564(ra) # 80005684 <_Z11printStringPKc>
    80006070:	00000613          	li	a2,0
    80006074:	00a00593          	li	a1,10
    80006078:	00048513          	mv	a0,s1
    8000607c:	fffff097          	auipc	ra,0xfffff
    80006080:	7b8080e7          	jalr	1976(ra) # 80005834 <_Z8printIntiii>
    80006084:	00003517          	auipc	a0,0x3
    80006088:	3e450513          	addi	a0,a0,996 # 80009468 <CONSOLE_STATUS+0x458>
    8000608c:	fffff097          	auipc	ra,0xfffff
    80006090:	5f8080e7          	jalr	1528(ra) # 80005684 <_Z11printStringPKc>
    for (; i < 13; i++) {
    80006094:	0014849b          	addiw	s1,s1,1
    80006098:	0ff4f493          	andi	s1,s1,255
    8000609c:	00c00793          	li	a5,12
    800060a0:	fc97f0e3          	bgeu	a5,s1,80006060 <_ZL11workerBodyDPv+0x20>
    }

    printString("D: dispatch\n");
    800060a4:	00003517          	auipc	a0,0x3
    800060a8:	1dc50513          	addi	a0,a0,476 # 80009280 <CONSOLE_STATUS+0x270>
    800060ac:	fffff097          	auipc	ra,0xfffff
    800060b0:	5d8080e7          	jalr	1496(ra) # 80005684 <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    800060b4:	00500313          	li	t1,5
    thread_dispatch();
    800060b8:	ffffb097          	auipc	ra,0xffffb
    800060bc:	66c080e7          	jalr	1644(ra) # 80001724 <_Z15thread_dispatchv>

    uint64 result = fibonacci(16);
    800060c0:	01000513          	li	a0,16
    800060c4:	00000097          	auipc	ra,0x0
    800060c8:	f08080e7          	jalr	-248(ra) # 80005fcc <_ZL9fibonaccim>
    800060cc:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    800060d0:	00003517          	auipc	a0,0x3
    800060d4:	1c050513          	addi	a0,a0,448 # 80009290 <CONSOLE_STATUS+0x280>
    800060d8:	fffff097          	auipc	ra,0xfffff
    800060dc:	5ac080e7          	jalr	1452(ra) # 80005684 <_Z11printStringPKc>
    800060e0:	00000613          	li	a2,0
    800060e4:	00a00593          	li	a1,10
    800060e8:	0009051b          	sext.w	a0,s2
    800060ec:	fffff097          	auipc	ra,0xfffff
    800060f0:	748080e7          	jalr	1864(ra) # 80005834 <_Z8printIntiii>
    800060f4:	00003517          	auipc	a0,0x3
    800060f8:	37450513          	addi	a0,a0,884 # 80009468 <CONSOLE_STATUS+0x458>
    800060fc:	fffff097          	auipc	ra,0xfffff
    80006100:	588080e7          	jalr	1416(ra) # 80005684 <_Z11printStringPKc>
    80006104:	0400006f          	j	80006144 <_ZL11workerBodyDPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80006108:	00003517          	auipc	a0,0x3
    8000610c:	17050513          	addi	a0,a0,368 # 80009278 <CONSOLE_STATUS+0x268>
    80006110:	fffff097          	auipc	ra,0xfffff
    80006114:	574080e7          	jalr	1396(ra) # 80005684 <_Z11printStringPKc>
    80006118:	00000613          	li	a2,0
    8000611c:	00a00593          	li	a1,10
    80006120:	00048513          	mv	a0,s1
    80006124:	fffff097          	auipc	ra,0xfffff
    80006128:	710080e7          	jalr	1808(ra) # 80005834 <_Z8printIntiii>
    8000612c:	00003517          	auipc	a0,0x3
    80006130:	33c50513          	addi	a0,a0,828 # 80009468 <CONSOLE_STATUS+0x458>
    80006134:	fffff097          	auipc	ra,0xfffff
    80006138:	550080e7          	jalr	1360(ra) # 80005684 <_Z11printStringPKc>
    for (; i < 16; i++) {
    8000613c:	0014849b          	addiw	s1,s1,1
    80006140:	0ff4f493          	andi	s1,s1,255
    80006144:	00f00793          	li	a5,15
    80006148:	fc97f0e3          	bgeu	a5,s1,80006108 <_ZL11workerBodyDPv+0xc8>
    }

    printString("D finished!\n");
    8000614c:	00003517          	auipc	a0,0x3
    80006150:	15450513          	addi	a0,a0,340 # 800092a0 <CONSOLE_STATUS+0x290>
    80006154:	fffff097          	auipc	ra,0xfffff
    80006158:	530080e7          	jalr	1328(ra) # 80005684 <_Z11printStringPKc>
    finishedD = true;
    8000615c:	00100793          	li	a5,1
    80006160:	00006717          	auipc	a4,0x6
    80006164:	d4f70d23          	sb	a5,-678(a4) # 8000beba <_ZL9finishedD>
    thread_dispatch();
    80006168:	ffffb097          	auipc	ra,0xffffb
    8000616c:	5bc080e7          	jalr	1468(ra) # 80001724 <_Z15thread_dispatchv>
}
    80006170:	01813083          	ld	ra,24(sp)
    80006174:	01013403          	ld	s0,16(sp)
    80006178:	00813483          	ld	s1,8(sp)
    8000617c:	00013903          	ld	s2,0(sp)
    80006180:	02010113          	addi	sp,sp,32
    80006184:	00008067          	ret

0000000080006188 <_ZL11workerBodyCPv>:
static void workerBodyC(void* arg) {
    80006188:	fe010113          	addi	sp,sp,-32
    8000618c:	00113c23          	sd	ra,24(sp)
    80006190:	00813823          	sd	s0,16(sp)
    80006194:	00913423          	sd	s1,8(sp)
    80006198:	01213023          	sd	s2,0(sp)
    8000619c:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    800061a0:	00000493          	li	s1,0
    800061a4:	0400006f          	j	800061e4 <_ZL11workerBodyCPv+0x5c>
        printString("C: i="); printInt(i); printString("\n");
    800061a8:	00003517          	auipc	a0,0x3
    800061ac:	0a050513          	addi	a0,a0,160 # 80009248 <CONSOLE_STATUS+0x238>
    800061b0:	fffff097          	auipc	ra,0xfffff
    800061b4:	4d4080e7          	jalr	1236(ra) # 80005684 <_Z11printStringPKc>
    800061b8:	00000613          	li	a2,0
    800061bc:	00a00593          	li	a1,10
    800061c0:	00048513          	mv	a0,s1
    800061c4:	fffff097          	auipc	ra,0xfffff
    800061c8:	670080e7          	jalr	1648(ra) # 80005834 <_Z8printIntiii>
    800061cc:	00003517          	auipc	a0,0x3
    800061d0:	29c50513          	addi	a0,a0,668 # 80009468 <CONSOLE_STATUS+0x458>
    800061d4:	fffff097          	auipc	ra,0xfffff
    800061d8:	4b0080e7          	jalr	1200(ra) # 80005684 <_Z11printStringPKc>
    for (; i < 3; i++) {
    800061dc:	0014849b          	addiw	s1,s1,1
    800061e0:	0ff4f493          	andi	s1,s1,255
    800061e4:	00200793          	li	a5,2
    800061e8:	fc97f0e3          	bgeu	a5,s1,800061a8 <_ZL11workerBodyCPv+0x20>
    printString("C: dispatch\n");
    800061ec:	00003517          	auipc	a0,0x3
    800061f0:	06450513          	addi	a0,a0,100 # 80009250 <CONSOLE_STATUS+0x240>
    800061f4:	fffff097          	auipc	ra,0xfffff
    800061f8:	490080e7          	jalr	1168(ra) # 80005684 <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    800061fc:	00700313          	li	t1,7
    thread_dispatch();
    80006200:	ffffb097          	auipc	ra,0xffffb
    80006204:	524080e7          	jalr	1316(ra) # 80001724 <_Z15thread_dispatchv>
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    80006208:	00030913          	mv	s2,t1
    printString("C: t1="); printInt(t1); printString("\n");
    8000620c:	00003517          	auipc	a0,0x3
    80006210:	05450513          	addi	a0,a0,84 # 80009260 <CONSOLE_STATUS+0x250>
    80006214:	fffff097          	auipc	ra,0xfffff
    80006218:	470080e7          	jalr	1136(ra) # 80005684 <_Z11printStringPKc>
    8000621c:	00000613          	li	a2,0
    80006220:	00a00593          	li	a1,10
    80006224:	0009051b          	sext.w	a0,s2
    80006228:	fffff097          	auipc	ra,0xfffff
    8000622c:	60c080e7          	jalr	1548(ra) # 80005834 <_Z8printIntiii>
    80006230:	00003517          	auipc	a0,0x3
    80006234:	23850513          	addi	a0,a0,568 # 80009468 <CONSOLE_STATUS+0x458>
    80006238:	fffff097          	auipc	ra,0xfffff
    8000623c:	44c080e7          	jalr	1100(ra) # 80005684 <_Z11printStringPKc>
    uint64 result = fibonacci(12);
    80006240:	00c00513          	li	a0,12
    80006244:	00000097          	auipc	ra,0x0
    80006248:	d88080e7          	jalr	-632(ra) # 80005fcc <_ZL9fibonaccim>
    8000624c:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    80006250:	00003517          	auipc	a0,0x3
    80006254:	01850513          	addi	a0,a0,24 # 80009268 <CONSOLE_STATUS+0x258>
    80006258:	fffff097          	auipc	ra,0xfffff
    8000625c:	42c080e7          	jalr	1068(ra) # 80005684 <_Z11printStringPKc>
    80006260:	00000613          	li	a2,0
    80006264:	00a00593          	li	a1,10
    80006268:	0009051b          	sext.w	a0,s2
    8000626c:	fffff097          	auipc	ra,0xfffff
    80006270:	5c8080e7          	jalr	1480(ra) # 80005834 <_Z8printIntiii>
    80006274:	00003517          	auipc	a0,0x3
    80006278:	1f450513          	addi	a0,a0,500 # 80009468 <CONSOLE_STATUS+0x458>
    8000627c:	fffff097          	auipc	ra,0xfffff
    80006280:	408080e7          	jalr	1032(ra) # 80005684 <_Z11printStringPKc>
    80006284:	0400006f          	j	800062c4 <_ZL11workerBodyCPv+0x13c>
        printString("C: i="); printInt(i); printString("\n");
    80006288:	00003517          	auipc	a0,0x3
    8000628c:	fc050513          	addi	a0,a0,-64 # 80009248 <CONSOLE_STATUS+0x238>
    80006290:	fffff097          	auipc	ra,0xfffff
    80006294:	3f4080e7          	jalr	1012(ra) # 80005684 <_Z11printStringPKc>
    80006298:	00000613          	li	a2,0
    8000629c:	00a00593          	li	a1,10
    800062a0:	00048513          	mv	a0,s1
    800062a4:	fffff097          	auipc	ra,0xfffff
    800062a8:	590080e7          	jalr	1424(ra) # 80005834 <_Z8printIntiii>
    800062ac:	00003517          	auipc	a0,0x3
    800062b0:	1bc50513          	addi	a0,a0,444 # 80009468 <CONSOLE_STATUS+0x458>
    800062b4:	fffff097          	auipc	ra,0xfffff
    800062b8:	3d0080e7          	jalr	976(ra) # 80005684 <_Z11printStringPKc>
    for (; i < 6; i++) {
    800062bc:	0014849b          	addiw	s1,s1,1
    800062c0:	0ff4f493          	andi	s1,s1,255
    800062c4:	00500793          	li	a5,5
    800062c8:	fc97f0e3          	bgeu	a5,s1,80006288 <_ZL11workerBodyCPv+0x100>
    printString("A finished!\n");
    800062cc:	00003517          	auipc	a0,0x3
    800062d0:	f5450513          	addi	a0,a0,-172 # 80009220 <CONSOLE_STATUS+0x210>
    800062d4:	fffff097          	auipc	ra,0xfffff
    800062d8:	3b0080e7          	jalr	944(ra) # 80005684 <_Z11printStringPKc>
    finishedC = true;
    800062dc:	00100793          	li	a5,1
    800062e0:	00006717          	auipc	a4,0x6
    800062e4:	bcf70da3          	sb	a5,-1061(a4) # 8000bebb <_ZL9finishedC>
    thread_dispatch();
    800062e8:	ffffb097          	auipc	ra,0xffffb
    800062ec:	43c080e7          	jalr	1084(ra) # 80001724 <_Z15thread_dispatchv>
}
    800062f0:	01813083          	ld	ra,24(sp)
    800062f4:	01013403          	ld	s0,16(sp)
    800062f8:	00813483          	ld	s1,8(sp)
    800062fc:	00013903          	ld	s2,0(sp)
    80006300:	02010113          	addi	sp,sp,32
    80006304:	00008067          	ret

0000000080006308 <_ZL11workerBodyBPv>:
static void workerBodyB(void* arg) {
    80006308:	fe010113          	addi	sp,sp,-32
    8000630c:	00113c23          	sd	ra,24(sp)
    80006310:	00813823          	sd	s0,16(sp)
    80006314:	00913423          	sd	s1,8(sp)
    80006318:	01213023          	sd	s2,0(sp)
    8000631c:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++) {
    80006320:	00000913          	li	s2,0
    80006324:	0400006f          	j	80006364 <_ZL11workerBodyBPv+0x5c>
            thread_dispatch();
    80006328:	ffffb097          	auipc	ra,0xffffb
    8000632c:	3fc080e7          	jalr	1020(ra) # 80001724 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    80006330:	00148493          	addi	s1,s1,1
    80006334:	000027b7          	lui	a5,0x2
    80006338:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    8000633c:	0097ee63          	bltu	a5,s1,80006358 <_ZL11workerBodyBPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80006340:	00000713          	li	a4,0
    80006344:	000077b7          	lui	a5,0x7
    80006348:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    8000634c:	fce7eee3          	bltu	a5,a4,80006328 <_ZL11workerBodyBPv+0x20>
    80006350:	00170713          	addi	a4,a4,1
    80006354:	ff1ff06f          	j	80006344 <_ZL11workerBodyBPv+0x3c>
        if (i == 10) {
    80006358:	00a00793          	li	a5,10
    8000635c:	04f90663          	beq	s2,a5,800063a8 <_ZL11workerBodyBPv+0xa0>
    for (uint64 i = 0; i < 16; i++) {
    80006360:	00190913          	addi	s2,s2,1
    80006364:	00f00793          	li	a5,15
    80006368:	0527e463          	bltu	a5,s2,800063b0 <_ZL11workerBodyBPv+0xa8>
        printString("B: i="); printInt(i); printString("\n");
    8000636c:	00003517          	auipc	a0,0x3
    80006370:	ec450513          	addi	a0,a0,-316 # 80009230 <CONSOLE_STATUS+0x220>
    80006374:	fffff097          	auipc	ra,0xfffff
    80006378:	310080e7          	jalr	784(ra) # 80005684 <_Z11printStringPKc>
    8000637c:	00000613          	li	a2,0
    80006380:	00a00593          	li	a1,10
    80006384:	0009051b          	sext.w	a0,s2
    80006388:	fffff097          	auipc	ra,0xfffff
    8000638c:	4ac080e7          	jalr	1196(ra) # 80005834 <_Z8printIntiii>
    80006390:	00003517          	auipc	a0,0x3
    80006394:	0d850513          	addi	a0,a0,216 # 80009468 <CONSOLE_STATUS+0x458>
    80006398:	fffff097          	auipc	ra,0xfffff
    8000639c:	2ec080e7          	jalr	748(ra) # 80005684 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    800063a0:	00000493          	li	s1,0
    800063a4:	f91ff06f          	j	80006334 <_ZL11workerBodyBPv+0x2c>
            asm volatile("csrr t6, sepc");
    800063a8:	14102ff3          	csrr	t6,sepc
    800063ac:	fb5ff06f          	j	80006360 <_ZL11workerBodyBPv+0x58>
    printString("B finished!\n");
    800063b0:	00003517          	auipc	a0,0x3
    800063b4:	e8850513          	addi	a0,a0,-376 # 80009238 <CONSOLE_STATUS+0x228>
    800063b8:	fffff097          	auipc	ra,0xfffff
    800063bc:	2cc080e7          	jalr	716(ra) # 80005684 <_Z11printStringPKc>
    finishedB = true;
    800063c0:	00100793          	li	a5,1
    800063c4:	00006717          	auipc	a4,0x6
    800063c8:	aef70c23          	sb	a5,-1288(a4) # 8000bebc <_ZL9finishedB>
    thread_dispatch();
    800063cc:	ffffb097          	auipc	ra,0xffffb
    800063d0:	358080e7          	jalr	856(ra) # 80001724 <_Z15thread_dispatchv>
}
    800063d4:	01813083          	ld	ra,24(sp)
    800063d8:	01013403          	ld	s0,16(sp)
    800063dc:	00813483          	ld	s1,8(sp)
    800063e0:	00013903          	ld	s2,0(sp)
    800063e4:	02010113          	addi	sp,sp,32
    800063e8:	00008067          	ret

00000000800063ec <_ZL11workerBodyAPv>:
static void workerBodyA(void* arg) {
    800063ec:	fe010113          	addi	sp,sp,-32
    800063f0:	00113c23          	sd	ra,24(sp)
    800063f4:	00813823          	sd	s0,16(sp)
    800063f8:	00913423          	sd	s1,8(sp)
    800063fc:	01213023          	sd	s2,0(sp)
    80006400:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++) {
    80006404:	00000913          	li	s2,0
    80006408:	0380006f          	j	80006440 <_ZL11workerBodyAPv+0x54>
            thread_dispatch();
    8000640c:	ffffb097          	auipc	ra,0xffffb
    80006410:	318080e7          	jalr	792(ra) # 80001724 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    80006414:	00148493          	addi	s1,s1,1
    80006418:	000027b7          	lui	a5,0x2
    8000641c:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80006420:	0097ee63          	bltu	a5,s1,8000643c <_ZL11workerBodyAPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80006424:	00000713          	li	a4,0
    80006428:	000077b7          	lui	a5,0x7
    8000642c:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80006430:	fce7eee3          	bltu	a5,a4,8000640c <_ZL11workerBodyAPv+0x20>
    80006434:	00170713          	addi	a4,a4,1
    80006438:	ff1ff06f          	j	80006428 <_ZL11workerBodyAPv+0x3c>
    for (uint64 i = 0; i < 10; i++) {
    8000643c:	00190913          	addi	s2,s2,1
    80006440:	00900793          	li	a5,9
    80006444:	0527e063          	bltu	a5,s2,80006484 <_ZL11workerBodyAPv+0x98>
        printString("A: i="); printInt(i); printString("\n");
    80006448:	00003517          	auipc	a0,0x3
    8000644c:	dd050513          	addi	a0,a0,-560 # 80009218 <CONSOLE_STATUS+0x208>
    80006450:	fffff097          	auipc	ra,0xfffff
    80006454:	234080e7          	jalr	564(ra) # 80005684 <_Z11printStringPKc>
    80006458:	00000613          	li	a2,0
    8000645c:	00a00593          	li	a1,10
    80006460:	0009051b          	sext.w	a0,s2
    80006464:	fffff097          	auipc	ra,0xfffff
    80006468:	3d0080e7          	jalr	976(ra) # 80005834 <_Z8printIntiii>
    8000646c:	00003517          	auipc	a0,0x3
    80006470:	ffc50513          	addi	a0,a0,-4 # 80009468 <CONSOLE_STATUS+0x458>
    80006474:	fffff097          	auipc	ra,0xfffff
    80006478:	210080e7          	jalr	528(ra) # 80005684 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    8000647c:	00000493          	li	s1,0
    80006480:	f99ff06f          	j	80006418 <_ZL11workerBodyAPv+0x2c>
    printString("A finished!\n");
    80006484:	00003517          	auipc	a0,0x3
    80006488:	d9c50513          	addi	a0,a0,-612 # 80009220 <CONSOLE_STATUS+0x210>
    8000648c:	fffff097          	auipc	ra,0xfffff
    80006490:	1f8080e7          	jalr	504(ra) # 80005684 <_Z11printStringPKc>
    finishedA = true;
    80006494:	00100793          	li	a5,1
    80006498:	00006717          	auipc	a4,0x6
    8000649c:	a2f702a3          	sb	a5,-1499(a4) # 8000bebd <_ZL9finishedA>
}
    800064a0:	01813083          	ld	ra,24(sp)
    800064a4:	01013403          	ld	s0,16(sp)
    800064a8:	00813483          	ld	s1,8(sp)
    800064ac:	00013903          	ld	s2,0(sp)
    800064b0:	02010113          	addi	sp,sp,32
    800064b4:	00008067          	ret

00000000800064b8 <_Z16System_Mode_testv>:


void System_Mode_test() {
    800064b8:	fd010113          	addi	sp,sp,-48
    800064bc:	02113423          	sd	ra,40(sp)
    800064c0:	02813023          	sd	s0,32(sp)
    800064c4:	03010413          	addi	s0,sp,48
    thread_t threads[4];
    thread_create(&threads[0], workerBodyA, nullptr);
    800064c8:	00000613          	li	a2,0
    800064cc:	00000597          	auipc	a1,0x0
    800064d0:	f2058593          	addi	a1,a1,-224 # 800063ec <_ZL11workerBodyAPv>
    800064d4:	fd040513          	addi	a0,s0,-48
    800064d8:	ffffb097          	auipc	ra,0xffffb
    800064dc:	194080e7          	jalr	404(ra) # 8000166c <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadA created\n");
    800064e0:	00003517          	auipc	a0,0x3
    800064e4:	dd050513          	addi	a0,a0,-560 # 800092b0 <CONSOLE_STATUS+0x2a0>
    800064e8:	fffff097          	auipc	ra,0xfffff
    800064ec:	19c080e7          	jalr	412(ra) # 80005684 <_Z11printStringPKc>

    thread_create(&threads[1], workerBodyB, nullptr);
    800064f0:	00000613          	li	a2,0
    800064f4:	00000597          	auipc	a1,0x0
    800064f8:	e1458593          	addi	a1,a1,-492 # 80006308 <_ZL11workerBodyBPv>
    800064fc:	fd840513          	addi	a0,s0,-40
    80006500:	ffffb097          	auipc	ra,0xffffb
    80006504:	16c080e7          	jalr	364(ra) # 8000166c <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadB created\n");
    80006508:	00003517          	auipc	a0,0x3
    8000650c:	dc050513          	addi	a0,a0,-576 # 800092c8 <CONSOLE_STATUS+0x2b8>
    80006510:	fffff097          	auipc	ra,0xfffff
    80006514:	174080e7          	jalr	372(ra) # 80005684 <_Z11printStringPKc>

    thread_create(&threads[2], workerBodyC, nullptr);
    80006518:	00000613          	li	a2,0
    8000651c:	00000597          	auipc	a1,0x0
    80006520:	c6c58593          	addi	a1,a1,-916 # 80006188 <_ZL11workerBodyCPv>
    80006524:	fe040513          	addi	a0,s0,-32
    80006528:	ffffb097          	auipc	ra,0xffffb
    8000652c:	144080e7          	jalr	324(ra) # 8000166c <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadC created\n");
    80006530:	00003517          	auipc	a0,0x3
    80006534:	db050513          	addi	a0,a0,-592 # 800092e0 <CONSOLE_STATUS+0x2d0>
    80006538:	fffff097          	auipc	ra,0xfffff
    8000653c:	14c080e7          	jalr	332(ra) # 80005684 <_Z11printStringPKc>

    thread_create(&threads[3], workerBodyD, nullptr);
    80006540:	00000613          	li	a2,0
    80006544:	00000597          	auipc	a1,0x0
    80006548:	afc58593          	addi	a1,a1,-1284 # 80006040 <_ZL11workerBodyDPv>
    8000654c:	fe840513          	addi	a0,s0,-24
    80006550:	ffffb097          	auipc	ra,0xffffb
    80006554:	11c080e7          	jalr	284(ra) # 8000166c <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadD created\n");
    80006558:	00003517          	auipc	a0,0x3
    8000655c:	da050513          	addi	a0,a0,-608 # 800092f8 <CONSOLE_STATUS+0x2e8>
    80006560:	fffff097          	auipc	ra,0xfffff
    80006564:	124080e7          	jalr	292(ra) # 80005684 <_Z11printStringPKc>
    80006568:	00c0006f          	j	80006574 <_Z16System_Mode_testv+0xbc>

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        thread_dispatch();
    8000656c:	ffffb097          	auipc	ra,0xffffb
    80006570:	1b8080e7          	jalr	440(ra) # 80001724 <_Z15thread_dispatchv>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    80006574:	00006797          	auipc	a5,0x6
    80006578:	9497c783          	lbu	a5,-1719(a5) # 8000bebd <_ZL9finishedA>
    8000657c:	fe0788e3          	beqz	a5,8000656c <_Z16System_Mode_testv+0xb4>
    80006580:	00006797          	auipc	a5,0x6
    80006584:	93c7c783          	lbu	a5,-1732(a5) # 8000bebc <_ZL9finishedB>
    80006588:	fe0782e3          	beqz	a5,8000656c <_Z16System_Mode_testv+0xb4>
    8000658c:	00006797          	auipc	a5,0x6
    80006590:	92f7c783          	lbu	a5,-1745(a5) # 8000bebb <_ZL9finishedC>
    80006594:	fc078ce3          	beqz	a5,8000656c <_Z16System_Mode_testv+0xb4>
    80006598:	00006797          	auipc	a5,0x6
    8000659c:	9227c783          	lbu	a5,-1758(a5) # 8000beba <_ZL9finishedD>
    800065a0:	fc0786e3          	beqz	a5,8000656c <_Z16System_Mode_testv+0xb4>
    }

}
    800065a4:	02813083          	ld	ra,40(sp)
    800065a8:	02013403          	ld	s0,32(sp)
    800065ac:	03010113          	addi	sp,sp,48
    800065b0:	00008067          	ret

00000000800065b4 <_ZN6BufferC1Ei>:
#include "buffer.hpp"

Buffer::Buffer(int _cap) : cap(_cap + 1), head(0), tail(0) {
    800065b4:	fe010113          	addi	sp,sp,-32
    800065b8:	00113c23          	sd	ra,24(sp)
    800065bc:	00813823          	sd	s0,16(sp)
    800065c0:	00913423          	sd	s1,8(sp)
    800065c4:	01213023          	sd	s2,0(sp)
    800065c8:	02010413          	addi	s0,sp,32
    800065cc:	00050493          	mv	s1,a0
    800065d0:	00058913          	mv	s2,a1
    800065d4:	0015879b          	addiw	a5,a1,1
    800065d8:	0007851b          	sext.w	a0,a5
    800065dc:	00f4a023          	sw	a5,0(s1)
    800065e0:	0004a823          	sw	zero,16(s1)
    800065e4:	0004aa23          	sw	zero,20(s1)
    buffer = (int *)mem_alloc(sizeof(int) * cap);
    800065e8:	00251513          	slli	a0,a0,0x2
    800065ec:	ffffb097          	auipc	ra,0xffffb
    800065f0:	018080e7          	jalr	24(ra) # 80001604 <_Z9mem_allocm>
    800065f4:	00a4b423          	sd	a0,8(s1)
    sem_open(&itemAvailable, 0);
    800065f8:	00000593          	li	a1,0
    800065fc:	02048513          	addi	a0,s1,32
    80006600:	ffffb097          	auipc	ra,0xffffb
    80006604:	168080e7          	jalr	360(ra) # 80001768 <_Z8sem_openPP4_semj>
    sem_open(&spaceAvailable, _cap);
    80006608:	00090593          	mv	a1,s2
    8000660c:	01848513          	addi	a0,s1,24
    80006610:	ffffb097          	auipc	ra,0xffffb
    80006614:	158080e7          	jalr	344(ra) # 80001768 <_Z8sem_openPP4_semj>
    sem_open(&mutexHead, 1);
    80006618:	00100593          	li	a1,1
    8000661c:	02848513          	addi	a0,s1,40
    80006620:	ffffb097          	auipc	ra,0xffffb
    80006624:	148080e7          	jalr	328(ra) # 80001768 <_Z8sem_openPP4_semj>
    sem_open(&mutexTail, 1);
    80006628:	00100593          	li	a1,1
    8000662c:	03048513          	addi	a0,s1,48
    80006630:	ffffb097          	auipc	ra,0xffffb
    80006634:	138080e7          	jalr	312(ra) # 80001768 <_Z8sem_openPP4_semj>
}
    80006638:	01813083          	ld	ra,24(sp)
    8000663c:	01013403          	ld	s0,16(sp)
    80006640:	00813483          	ld	s1,8(sp)
    80006644:	00013903          	ld	s2,0(sp)
    80006648:	02010113          	addi	sp,sp,32
    8000664c:	00008067          	ret

0000000080006650 <_ZN6Buffer3putEi>:
    sem_close(spaceAvailable);
    sem_close(mutexTail);
    sem_close(mutexHead);
}

void Buffer::put(int val) {
    80006650:	fe010113          	addi	sp,sp,-32
    80006654:	00113c23          	sd	ra,24(sp)
    80006658:	00813823          	sd	s0,16(sp)
    8000665c:	00913423          	sd	s1,8(sp)
    80006660:	01213023          	sd	s2,0(sp)
    80006664:	02010413          	addi	s0,sp,32
    80006668:	00050493          	mv	s1,a0
    8000666c:	00058913          	mv	s2,a1
    sem_wait(spaceAvailable);
    80006670:	01853503          	ld	a0,24(a0)
    80006674:	ffffb097          	auipc	ra,0xffffb
    80006678:	170080e7          	jalr	368(ra) # 800017e4 <_Z8sem_waitP4_sem>

    sem_wait(mutexTail);
    8000667c:	0304b503          	ld	a0,48(s1)
    80006680:	ffffb097          	auipc	ra,0xffffb
    80006684:	164080e7          	jalr	356(ra) # 800017e4 <_Z8sem_waitP4_sem>
    buffer[tail] = val;
    80006688:	0084b783          	ld	a5,8(s1)
    8000668c:	0144a703          	lw	a4,20(s1)
    80006690:	00271713          	slli	a4,a4,0x2
    80006694:	00e787b3          	add	a5,a5,a4
    80006698:	0127a023          	sw	s2,0(a5)
    tail = (tail + 1) % cap;
    8000669c:	0144a783          	lw	a5,20(s1)
    800066a0:	0017879b          	addiw	a5,a5,1
    800066a4:	0004a703          	lw	a4,0(s1)
    800066a8:	02e7e7bb          	remw	a5,a5,a4
    800066ac:	00f4aa23          	sw	a5,20(s1)
    sem_signal(mutexTail);
    800066b0:	0304b503          	ld	a0,48(s1)
    800066b4:	ffffb097          	auipc	ra,0xffffb
    800066b8:	164080e7          	jalr	356(ra) # 80001818 <_Z10sem_signalP4_sem>

    sem_signal(itemAvailable);
    800066bc:	0204b503          	ld	a0,32(s1)
    800066c0:	ffffb097          	auipc	ra,0xffffb
    800066c4:	158080e7          	jalr	344(ra) # 80001818 <_Z10sem_signalP4_sem>

}
    800066c8:	01813083          	ld	ra,24(sp)
    800066cc:	01013403          	ld	s0,16(sp)
    800066d0:	00813483          	ld	s1,8(sp)
    800066d4:	00013903          	ld	s2,0(sp)
    800066d8:	02010113          	addi	sp,sp,32
    800066dc:	00008067          	ret

00000000800066e0 <_ZN6Buffer3getEv>:

int Buffer::get() {
    800066e0:	fe010113          	addi	sp,sp,-32
    800066e4:	00113c23          	sd	ra,24(sp)
    800066e8:	00813823          	sd	s0,16(sp)
    800066ec:	00913423          	sd	s1,8(sp)
    800066f0:	01213023          	sd	s2,0(sp)
    800066f4:	02010413          	addi	s0,sp,32
    800066f8:	00050493          	mv	s1,a0
    sem_wait(itemAvailable);
    800066fc:	02053503          	ld	a0,32(a0)
    80006700:	ffffb097          	auipc	ra,0xffffb
    80006704:	0e4080e7          	jalr	228(ra) # 800017e4 <_Z8sem_waitP4_sem>

    sem_wait(mutexHead);
    80006708:	0284b503          	ld	a0,40(s1)
    8000670c:	ffffb097          	auipc	ra,0xffffb
    80006710:	0d8080e7          	jalr	216(ra) # 800017e4 <_Z8sem_waitP4_sem>

    int ret = buffer[head];
    80006714:	0084b703          	ld	a4,8(s1)
    80006718:	0104a783          	lw	a5,16(s1)
    8000671c:	00279693          	slli	a3,a5,0x2
    80006720:	00d70733          	add	a4,a4,a3
    80006724:	00072903          	lw	s2,0(a4)
    head = (head + 1) % cap;
    80006728:	0017879b          	addiw	a5,a5,1
    8000672c:	0004a703          	lw	a4,0(s1)
    80006730:	02e7e7bb          	remw	a5,a5,a4
    80006734:	00f4a823          	sw	a5,16(s1)
    sem_signal(mutexHead);
    80006738:	0284b503          	ld	a0,40(s1)
    8000673c:	ffffb097          	auipc	ra,0xffffb
    80006740:	0dc080e7          	jalr	220(ra) # 80001818 <_Z10sem_signalP4_sem>

    sem_signal(spaceAvailable);
    80006744:	0184b503          	ld	a0,24(s1)
    80006748:	ffffb097          	auipc	ra,0xffffb
    8000674c:	0d0080e7          	jalr	208(ra) # 80001818 <_Z10sem_signalP4_sem>

    return ret;
}
    80006750:	00090513          	mv	a0,s2
    80006754:	01813083          	ld	ra,24(sp)
    80006758:	01013403          	ld	s0,16(sp)
    8000675c:	00813483          	ld	s1,8(sp)
    80006760:	00013903          	ld	s2,0(sp)
    80006764:	02010113          	addi	sp,sp,32
    80006768:	00008067          	ret

000000008000676c <_ZN6Buffer6getCntEv>:

int Buffer::getCnt() {
    8000676c:	fe010113          	addi	sp,sp,-32
    80006770:	00113c23          	sd	ra,24(sp)
    80006774:	00813823          	sd	s0,16(sp)
    80006778:	00913423          	sd	s1,8(sp)
    8000677c:	01213023          	sd	s2,0(sp)
    80006780:	02010413          	addi	s0,sp,32
    80006784:	00050493          	mv	s1,a0
    int ret;

    sem_wait(mutexHead);
    80006788:	02853503          	ld	a0,40(a0)
    8000678c:	ffffb097          	auipc	ra,0xffffb
    80006790:	058080e7          	jalr	88(ra) # 800017e4 <_Z8sem_waitP4_sem>
    sem_wait(mutexTail);
    80006794:	0304b503          	ld	a0,48(s1)
    80006798:	ffffb097          	auipc	ra,0xffffb
    8000679c:	04c080e7          	jalr	76(ra) # 800017e4 <_Z8sem_waitP4_sem>

    if (tail >= head) {
    800067a0:	0144a783          	lw	a5,20(s1)
    800067a4:	0104a903          	lw	s2,16(s1)
    800067a8:	0327ce63          	blt	a5,s2,800067e4 <_ZN6Buffer6getCntEv+0x78>
        ret = tail - head;
    800067ac:	4127893b          	subw	s2,a5,s2
    } else {
        ret = cap - head + tail;
    }

    sem_signal(mutexTail);
    800067b0:	0304b503          	ld	a0,48(s1)
    800067b4:	ffffb097          	auipc	ra,0xffffb
    800067b8:	064080e7          	jalr	100(ra) # 80001818 <_Z10sem_signalP4_sem>
    sem_signal(mutexHead);
    800067bc:	0284b503          	ld	a0,40(s1)
    800067c0:	ffffb097          	auipc	ra,0xffffb
    800067c4:	058080e7          	jalr	88(ra) # 80001818 <_Z10sem_signalP4_sem>

    return ret;
}
    800067c8:	00090513          	mv	a0,s2
    800067cc:	01813083          	ld	ra,24(sp)
    800067d0:	01013403          	ld	s0,16(sp)
    800067d4:	00813483          	ld	s1,8(sp)
    800067d8:	00013903          	ld	s2,0(sp)
    800067dc:	02010113          	addi	sp,sp,32
    800067e0:	00008067          	ret
        ret = cap - head + tail;
    800067e4:	0004a703          	lw	a4,0(s1)
    800067e8:	4127093b          	subw	s2,a4,s2
    800067ec:	00f9093b          	addw	s2,s2,a5
    800067f0:	fc1ff06f          	j	800067b0 <_ZN6Buffer6getCntEv+0x44>

00000000800067f4 <_ZN6BufferD1Ev>:
Buffer::~Buffer() {
    800067f4:	fe010113          	addi	sp,sp,-32
    800067f8:	00113c23          	sd	ra,24(sp)
    800067fc:	00813823          	sd	s0,16(sp)
    80006800:	00913423          	sd	s1,8(sp)
    80006804:	02010413          	addi	s0,sp,32
    80006808:	00050493          	mv	s1,a0
    putc('\n');
    8000680c:	00a00513          	li	a0,10
    80006810:	ffffb097          	auipc	ra,0xffffb
    80006814:	104080e7          	jalr	260(ra) # 80001914 <_Z4putcc>
    printString("Buffer deleted!\n");
    80006818:	00003517          	auipc	a0,0x3
    8000681c:	af850513          	addi	a0,a0,-1288 # 80009310 <CONSOLE_STATUS+0x300>
    80006820:	fffff097          	auipc	ra,0xfffff
    80006824:	e64080e7          	jalr	-412(ra) # 80005684 <_Z11printStringPKc>
    while (getCnt() > 0) {
    80006828:	00048513          	mv	a0,s1
    8000682c:	00000097          	auipc	ra,0x0
    80006830:	f40080e7          	jalr	-192(ra) # 8000676c <_ZN6Buffer6getCntEv>
    80006834:	02a05c63          	blez	a0,8000686c <_ZN6BufferD1Ev+0x78>
        char ch = buffer[head];
    80006838:	0084b783          	ld	a5,8(s1)
    8000683c:	0104a703          	lw	a4,16(s1)
    80006840:	00271713          	slli	a4,a4,0x2
    80006844:	00e787b3          	add	a5,a5,a4
        putc(ch);
    80006848:	0007c503          	lbu	a0,0(a5)
    8000684c:	ffffb097          	auipc	ra,0xffffb
    80006850:	0c8080e7          	jalr	200(ra) # 80001914 <_Z4putcc>
        head = (head + 1) % cap;
    80006854:	0104a783          	lw	a5,16(s1)
    80006858:	0017879b          	addiw	a5,a5,1
    8000685c:	0004a703          	lw	a4,0(s1)
    80006860:	02e7e7bb          	remw	a5,a5,a4
    80006864:	00f4a823          	sw	a5,16(s1)
    while (getCnt() > 0) {
    80006868:	fc1ff06f          	j	80006828 <_ZN6BufferD1Ev+0x34>
    putc('!');
    8000686c:	02100513          	li	a0,33
    80006870:	ffffb097          	auipc	ra,0xffffb
    80006874:	0a4080e7          	jalr	164(ra) # 80001914 <_Z4putcc>
    putc('\n');
    80006878:	00a00513          	li	a0,10
    8000687c:	ffffb097          	auipc	ra,0xffffb
    80006880:	098080e7          	jalr	152(ra) # 80001914 <_Z4putcc>
    mem_free(buffer);
    80006884:	0084b503          	ld	a0,8(s1)
    80006888:	ffffb097          	auipc	ra,0xffffb
    8000688c:	db0080e7          	jalr	-592(ra) # 80001638 <_Z8mem_freePv>
    sem_close(itemAvailable);
    80006890:	0204b503          	ld	a0,32(s1)
    80006894:	ffffb097          	auipc	ra,0xffffb
    80006898:	f1c080e7          	jalr	-228(ra) # 800017b0 <_Z9sem_closeP4_sem>
    sem_close(spaceAvailable);
    8000689c:	0184b503          	ld	a0,24(s1)
    800068a0:	ffffb097          	auipc	ra,0xffffb
    800068a4:	f10080e7          	jalr	-240(ra) # 800017b0 <_Z9sem_closeP4_sem>
    sem_close(mutexTail);
    800068a8:	0304b503          	ld	a0,48(s1)
    800068ac:	ffffb097          	auipc	ra,0xffffb
    800068b0:	f04080e7          	jalr	-252(ra) # 800017b0 <_Z9sem_closeP4_sem>
    sem_close(mutexHead);
    800068b4:	0284b503          	ld	a0,40(s1)
    800068b8:	ffffb097          	auipc	ra,0xffffb
    800068bc:	ef8080e7          	jalr	-264(ra) # 800017b0 <_Z9sem_closeP4_sem>
}
    800068c0:	01813083          	ld	ra,24(sp)
    800068c4:	01013403          	ld	s0,16(sp)
    800068c8:	00813483          	ld	s1,8(sp)
    800068cc:	02010113          	addi	sp,sp,32
    800068d0:	00008067          	ret

00000000800068d4 <start>:
    800068d4:	ff010113          	addi	sp,sp,-16
    800068d8:	00813423          	sd	s0,8(sp)
    800068dc:	01010413          	addi	s0,sp,16
    800068e0:	300027f3          	csrr	a5,mstatus
    800068e4:	ffffe737          	lui	a4,0xffffe
    800068e8:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <end+0xffffffff7fff16df>
    800068ec:	00e7f7b3          	and	a5,a5,a4
    800068f0:	00001737          	lui	a4,0x1
    800068f4:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    800068f8:	00e7e7b3          	or	a5,a5,a4
    800068fc:	30079073          	csrw	mstatus,a5
    80006900:	00000797          	auipc	a5,0x0
    80006904:	16078793          	addi	a5,a5,352 # 80006a60 <system_main>
    80006908:	34179073          	csrw	mepc,a5
    8000690c:	00000793          	li	a5,0
    80006910:	18079073          	csrw	satp,a5
    80006914:	000107b7          	lui	a5,0x10
    80006918:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    8000691c:	30279073          	csrw	medeleg,a5
    80006920:	30379073          	csrw	mideleg,a5
    80006924:	104027f3          	csrr	a5,sie
    80006928:	2227e793          	ori	a5,a5,546
    8000692c:	10479073          	csrw	sie,a5
    80006930:	fff00793          	li	a5,-1
    80006934:	00a7d793          	srli	a5,a5,0xa
    80006938:	3b079073          	csrw	pmpaddr0,a5
    8000693c:	00f00793          	li	a5,15
    80006940:	3a079073          	csrw	pmpcfg0,a5
    80006944:	f14027f3          	csrr	a5,mhartid
    80006948:	0200c737          	lui	a4,0x200c
    8000694c:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80006950:	0007869b          	sext.w	a3,a5
    80006954:	00269713          	slli	a4,a3,0x2
    80006958:	000f4637          	lui	a2,0xf4
    8000695c:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80006960:	00d70733          	add	a4,a4,a3
    80006964:	0037979b          	slliw	a5,a5,0x3
    80006968:	020046b7          	lui	a3,0x2004
    8000696c:	00d787b3          	add	a5,a5,a3
    80006970:	00c585b3          	add	a1,a1,a2
    80006974:	00371693          	slli	a3,a4,0x3
    80006978:	00005717          	auipc	a4,0x5
    8000697c:	54870713          	addi	a4,a4,1352 # 8000bec0 <timer_scratch>
    80006980:	00b7b023          	sd	a1,0(a5)
    80006984:	00d70733          	add	a4,a4,a3
    80006988:	00f73c23          	sd	a5,24(a4)
    8000698c:	02c73023          	sd	a2,32(a4)
    80006990:	34071073          	csrw	mscratch,a4
    80006994:	00000797          	auipc	a5,0x0
    80006998:	6ec78793          	addi	a5,a5,1772 # 80007080 <timervec>
    8000699c:	30579073          	csrw	mtvec,a5
    800069a0:	300027f3          	csrr	a5,mstatus
    800069a4:	0087e793          	ori	a5,a5,8
    800069a8:	30079073          	csrw	mstatus,a5
    800069ac:	304027f3          	csrr	a5,mie
    800069b0:	0807e793          	ori	a5,a5,128
    800069b4:	30479073          	csrw	mie,a5
    800069b8:	f14027f3          	csrr	a5,mhartid
    800069bc:	0007879b          	sext.w	a5,a5
    800069c0:	00078213          	mv	tp,a5
    800069c4:	30200073          	mret
    800069c8:	00813403          	ld	s0,8(sp)
    800069cc:	01010113          	addi	sp,sp,16
    800069d0:	00008067          	ret

00000000800069d4 <timerinit>:
    800069d4:	ff010113          	addi	sp,sp,-16
    800069d8:	00813423          	sd	s0,8(sp)
    800069dc:	01010413          	addi	s0,sp,16
    800069e0:	f14027f3          	csrr	a5,mhartid
    800069e4:	0200c737          	lui	a4,0x200c
    800069e8:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    800069ec:	0007869b          	sext.w	a3,a5
    800069f0:	00269713          	slli	a4,a3,0x2
    800069f4:	000f4637          	lui	a2,0xf4
    800069f8:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    800069fc:	00d70733          	add	a4,a4,a3
    80006a00:	0037979b          	slliw	a5,a5,0x3
    80006a04:	020046b7          	lui	a3,0x2004
    80006a08:	00d787b3          	add	a5,a5,a3
    80006a0c:	00c585b3          	add	a1,a1,a2
    80006a10:	00371693          	slli	a3,a4,0x3
    80006a14:	00005717          	auipc	a4,0x5
    80006a18:	4ac70713          	addi	a4,a4,1196 # 8000bec0 <timer_scratch>
    80006a1c:	00b7b023          	sd	a1,0(a5)
    80006a20:	00d70733          	add	a4,a4,a3
    80006a24:	00f73c23          	sd	a5,24(a4)
    80006a28:	02c73023          	sd	a2,32(a4)
    80006a2c:	34071073          	csrw	mscratch,a4
    80006a30:	00000797          	auipc	a5,0x0
    80006a34:	65078793          	addi	a5,a5,1616 # 80007080 <timervec>
    80006a38:	30579073          	csrw	mtvec,a5
    80006a3c:	300027f3          	csrr	a5,mstatus
    80006a40:	0087e793          	ori	a5,a5,8
    80006a44:	30079073          	csrw	mstatus,a5
    80006a48:	304027f3          	csrr	a5,mie
    80006a4c:	0807e793          	ori	a5,a5,128
    80006a50:	30479073          	csrw	mie,a5
    80006a54:	00813403          	ld	s0,8(sp)
    80006a58:	01010113          	addi	sp,sp,16
    80006a5c:	00008067          	ret

0000000080006a60 <system_main>:
    80006a60:	fe010113          	addi	sp,sp,-32
    80006a64:	00813823          	sd	s0,16(sp)
    80006a68:	00913423          	sd	s1,8(sp)
    80006a6c:	00113c23          	sd	ra,24(sp)
    80006a70:	02010413          	addi	s0,sp,32
    80006a74:	00000097          	auipc	ra,0x0
    80006a78:	0c4080e7          	jalr	196(ra) # 80006b38 <cpuid>
    80006a7c:	00005497          	auipc	s1,0x5
    80006a80:	10448493          	addi	s1,s1,260 # 8000bb80 <started>
    80006a84:	02050263          	beqz	a0,80006aa8 <system_main+0x48>
    80006a88:	0004a783          	lw	a5,0(s1)
    80006a8c:	0007879b          	sext.w	a5,a5
    80006a90:	fe078ce3          	beqz	a5,80006a88 <system_main+0x28>
    80006a94:	0ff0000f          	fence
    80006a98:	00003517          	auipc	a0,0x3
    80006a9c:	b4850513          	addi	a0,a0,-1208 # 800095e0 <CONSOLE_STATUS+0x5d0>
    80006aa0:	00001097          	auipc	ra,0x1
    80006aa4:	a7c080e7          	jalr	-1412(ra) # 8000751c <panic>
    80006aa8:	00001097          	auipc	ra,0x1
    80006aac:	9d0080e7          	jalr	-1584(ra) # 80007478 <consoleinit>
    80006ab0:	00001097          	auipc	ra,0x1
    80006ab4:	15c080e7          	jalr	348(ra) # 80007c0c <printfinit>
    80006ab8:	00003517          	auipc	a0,0x3
    80006abc:	9b050513          	addi	a0,a0,-1616 # 80009468 <CONSOLE_STATUS+0x458>
    80006ac0:	00001097          	auipc	ra,0x1
    80006ac4:	ab8080e7          	jalr	-1352(ra) # 80007578 <__printf>
    80006ac8:	00003517          	auipc	a0,0x3
    80006acc:	ae850513          	addi	a0,a0,-1304 # 800095b0 <CONSOLE_STATUS+0x5a0>
    80006ad0:	00001097          	auipc	ra,0x1
    80006ad4:	aa8080e7          	jalr	-1368(ra) # 80007578 <__printf>
    80006ad8:	00003517          	auipc	a0,0x3
    80006adc:	99050513          	addi	a0,a0,-1648 # 80009468 <CONSOLE_STATUS+0x458>
    80006ae0:	00001097          	auipc	ra,0x1
    80006ae4:	a98080e7          	jalr	-1384(ra) # 80007578 <__printf>
    80006ae8:	00001097          	auipc	ra,0x1
    80006aec:	4b0080e7          	jalr	1200(ra) # 80007f98 <kinit>
    80006af0:	00000097          	auipc	ra,0x0
    80006af4:	148080e7          	jalr	328(ra) # 80006c38 <trapinit>
    80006af8:	00000097          	auipc	ra,0x0
    80006afc:	16c080e7          	jalr	364(ra) # 80006c64 <trapinithart>
    80006b00:	00000097          	auipc	ra,0x0
    80006b04:	5c0080e7          	jalr	1472(ra) # 800070c0 <plicinit>
    80006b08:	00000097          	auipc	ra,0x0
    80006b0c:	5e0080e7          	jalr	1504(ra) # 800070e8 <plicinithart>
    80006b10:	00000097          	auipc	ra,0x0
    80006b14:	078080e7          	jalr	120(ra) # 80006b88 <userinit>
    80006b18:	0ff0000f          	fence
    80006b1c:	00100793          	li	a5,1
    80006b20:	00003517          	auipc	a0,0x3
    80006b24:	aa850513          	addi	a0,a0,-1368 # 800095c8 <CONSOLE_STATUS+0x5b8>
    80006b28:	00f4a023          	sw	a5,0(s1)
    80006b2c:	00001097          	auipc	ra,0x1
    80006b30:	a4c080e7          	jalr	-1460(ra) # 80007578 <__printf>
    80006b34:	0000006f          	j	80006b34 <system_main+0xd4>

0000000080006b38 <cpuid>:
    80006b38:	ff010113          	addi	sp,sp,-16
    80006b3c:	00813423          	sd	s0,8(sp)
    80006b40:	01010413          	addi	s0,sp,16
    80006b44:	00020513          	mv	a0,tp
    80006b48:	00813403          	ld	s0,8(sp)
    80006b4c:	0005051b          	sext.w	a0,a0
    80006b50:	01010113          	addi	sp,sp,16
    80006b54:	00008067          	ret

0000000080006b58 <mycpu>:
    80006b58:	ff010113          	addi	sp,sp,-16
    80006b5c:	00813423          	sd	s0,8(sp)
    80006b60:	01010413          	addi	s0,sp,16
    80006b64:	00020793          	mv	a5,tp
    80006b68:	00813403          	ld	s0,8(sp)
    80006b6c:	0007879b          	sext.w	a5,a5
    80006b70:	00779793          	slli	a5,a5,0x7
    80006b74:	00006517          	auipc	a0,0x6
    80006b78:	37c50513          	addi	a0,a0,892 # 8000cef0 <cpus>
    80006b7c:	00f50533          	add	a0,a0,a5
    80006b80:	01010113          	addi	sp,sp,16
    80006b84:	00008067          	ret

0000000080006b88 <userinit>:
    80006b88:	ff010113          	addi	sp,sp,-16
    80006b8c:	00813423          	sd	s0,8(sp)
    80006b90:	01010413          	addi	s0,sp,16
    80006b94:	00813403          	ld	s0,8(sp)
    80006b98:	01010113          	addi	sp,sp,16
    80006b9c:	ffffb317          	auipc	t1,0xffffb
    80006ba0:	2a030067          	jr	672(t1) # 80001e3c <main>

0000000080006ba4 <either_copyout>:
    80006ba4:	ff010113          	addi	sp,sp,-16
    80006ba8:	00813023          	sd	s0,0(sp)
    80006bac:	00113423          	sd	ra,8(sp)
    80006bb0:	01010413          	addi	s0,sp,16
    80006bb4:	02051663          	bnez	a0,80006be0 <either_copyout+0x3c>
    80006bb8:	00058513          	mv	a0,a1
    80006bbc:	00060593          	mv	a1,a2
    80006bc0:	0006861b          	sext.w	a2,a3
    80006bc4:	00002097          	auipc	ra,0x2
    80006bc8:	c60080e7          	jalr	-928(ra) # 80008824 <__memmove>
    80006bcc:	00813083          	ld	ra,8(sp)
    80006bd0:	00013403          	ld	s0,0(sp)
    80006bd4:	00000513          	li	a0,0
    80006bd8:	01010113          	addi	sp,sp,16
    80006bdc:	00008067          	ret
    80006be0:	00003517          	auipc	a0,0x3
    80006be4:	a2850513          	addi	a0,a0,-1496 # 80009608 <CONSOLE_STATUS+0x5f8>
    80006be8:	00001097          	auipc	ra,0x1
    80006bec:	934080e7          	jalr	-1740(ra) # 8000751c <panic>

0000000080006bf0 <either_copyin>:
    80006bf0:	ff010113          	addi	sp,sp,-16
    80006bf4:	00813023          	sd	s0,0(sp)
    80006bf8:	00113423          	sd	ra,8(sp)
    80006bfc:	01010413          	addi	s0,sp,16
    80006c00:	02059463          	bnez	a1,80006c28 <either_copyin+0x38>
    80006c04:	00060593          	mv	a1,a2
    80006c08:	0006861b          	sext.w	a2,a3
    80006c0c:	00002097          	auipc	ra,0x2
    80006c10:	c18080e7          	jalr	-1000(ra) # 80008824 <__memmove>
    80006c14:	00813083          	ld	ra,8(sp)
    80006c18:	00013403          	ld	s0,0(sp)
    80006c1c:	00000513          	li	a0,0
    80006c20:	01010113          	addi	sp,sp,16
    80006c24:	00008067          	ret
    80006c28:	00003517          	auipc	a0,0x3
    80006c2c:	a0850513          	addi	a0,a0,-1528 # 80009630 <CONSOLE_STATUS+0x620>
    80006c30:	00001097          	auipc	ra,0x1
    80006c34:	8ec080e7          	jalr	-1812(ra) # 8000751c <panic>

0000000080006c38 <trapinit>:
    80006c38:	ff010113          	addi	sp,sp,-16
    80006c3c:	00813423          	sd	s0,8(sp)
    80006c40:	01010413          	addi	s0,sp,16
    80006c44:	00813403          	ld	s0,8(sp)
    80006c48:	00003597          	auipc	a1,0x3
    80006c4c:	a1058593          	addi	a1,a1,-1520 # 80009658 <CONSOLE_STATUS+0x648>
    80006c50:	00006517          	auipc	a0,0x6
    80006c54:	32050513          	addi	a0,a0,800 # 8000cf70 <tickslock>
    80006c58:	01010113          	addi	sp,sp,16
    80006c5c:	00001317          	auipc	t1,0x1
    80006c60:	5cc30067          	jr	1484(t1) # 80008228 <initlock>

0000000080006c64 <trapinithart>:
    80006c64:	ff010113          	addi	sp,sp,-16
    80006c68:	00813423          	sd	s0,8(sp)
    80006c6c:	01010413          	addi	s0,sp,16
    80006c70:	00000797          	auipc	a5,0x0
    80006c74:	30078793          	addi	a5,a5,768 # 80006f70 <kernelvec>
    80006c78:	10579073          	csrw	stvec,a5
    80006c7c:	00813403          	ld	s0,8(sp)
    80006c80:	01010113          	addi	sp,sp,16
    80006c84:	00008067          	ret

0000000080006c88 <usertrap>:
    80006c88:	ff010113          	addi	sp,sp,-16
    80006c8c:	00813423          	sd	s0,8(sp)
    80006c90:	01010413          	addi	s0,sp,16
    80006c94:	00813403          	ld	s0,8(sp)
    80006c98:	01010113          	addi	sp,sp,16
    80006c9c:	00008067          	ret

0000000080006ca0 <usertrapret>:
    80006ca0:	ff010113          	addi	sp,sp,-16
    80006ca4:	00813423          	sd	s0,8(sp)
    80006ca8:	01010413          	addi	s0,sp,16
    80006cac:	00813403          	ld	s0,8(sp)
    80006cb0:	01010113          	addi	sp,sp,16
    80006cb4:	00008067          	ret

0000000080006cb8 <kerneltrap>:
    80006cb8:	fe010113          	addi	sp,sp,-32
    80006cbc:	00813823          	sd	s0,16(sp)
    80006cc0:	00113c23          	sd	ra,24(sp)
    80006cc4:	00913423          	sd	s1,8(sp)
    80006cc8:	02010413          	addi	s0,sp,32
    80006ccc:	142025f3          	csrr	a1,scause
    80006cd0:	100027f3          	csrr	a5,sstatus
    80006cd4:	0027f793          	andi	a5,a5,2
    80006cd8:	10079c63          	bnez	a5,80006df0 <kerneltrap+0x138>
    80006cdc:	142027f3          	csrr	a5,scause
    80006ce0:	0207ce63          	bltz	a5,80006d1c <kerneltrap+0x64>
    80006ce4:	00003517          	auipc	a0,0x3
    80006ce8:	9bc50513          	addi	a0,a0,-1604 # 800096a0 <CONSOLE_STATUS+0x690>
    80006cec:	00001097          	auipc	ra,0x1
    80006cf0:	88c080e7          	jalr	-1908(ra) # 80007578 <__printf>
    80006cf4:	141025f3          	csrr	a1,sepc
    80006cf8:	14302673          	csrr	a2,stval
    80006cfc:	00003517          	auipc	a0,0x3
    80006d00:	9b450513          	addi	a0,a0,-1612 # 800096b0 <CONSOLE_STATUS+0x6a0>
    80006d04:	00001097          	auipc	ra,0x1
    80006d08:	874080e7          	jalr	-1932(ra) # 80007578 <__printf>
    80006d0c:	00003517          	auipc	a0,0x3
    80006d10:	9bc50513          	addi	a0,a0,-1604 # 800096c8 <CONSOLE_STATUS+0x6b8>
    80006d14:	00001097          	auipc	ra,0x1
    80006d18:	808080e7          	jalr	-2040(ra) # 8000751c <panic>
    80006d1c:	0ff7f713          	andi	a4,a5,255
    80006d20:	00900693          	li	a3,9
    80006d24:	04d70063          	beq	a4,a3,80006d64 <kerneltrap+0xac>
    80006d28:	fff00713          	li	a4,-1
    80006d2c:	03f71713          	slli	a4,a4,0x3f
    80006d30:	00170713          	addi	a4,a4,1
    80006d34:	fae798e3          	bne	a5,a4,80006ce4 <kerneltrap+0x2c>
    80006d38:	00000097          	auipc	ra,0x0
    80006d3c:	e00080e7          	jalr	-512(ra) # 80006b38 <cpuid>
    80006d40:	06050663          	beqz	a0,80006dac <kerneltrap+0xf4>
    80006d44:	144027f3          	csrr	a5,sip
    80006d48:	ffd7f793          	andi	a5,a5,-3
    80006d4c:	14479073          	csrw	sip,a5
    80006d50:	01813083          	ld	ra,24(sp)
    80006d54:	01013403          	ld	s0,16(sp)
    80006d58:	00813483          	ld	s1,8(sp)
    80006d5c:	02010113          	addi	sp,sp,32
    80006d60:	00008067          	ret
    80006d64:	00000097          	auipc	ra,0x0
    80006d68:	3d0080e7          	jalr	976(ra) # 80007134 <plic_claim>
    80006d6c:	00a00793          	li	a5,10
    80006d70:	00050493          	mv	s1,a0
    80006d74:	06f50863          	beq	a0,a5,80006de4 <kerneltrap+0x12c>
    80006d78:	fc050ce3          	beqz	a0,80006d50 <kerneltrap+0x98>
    80006d7c:	00050593          	mv	a1,a0
    80006d80:	00003517          	auipc	a0,0x3
    80006d84:	90050513          	addi	a0,a0,-1792 # 80009680 <CONSOLE_STATUS+0x670>
    80006d88:	00000097          	auipc	ra,0x0
    80006d8c:	7f0080e7          	jalr	2032(ra) # 80007578 <__printf>
    80006d90:	01013403          	ld	s0,16(sp)
    80006d94:	01813083          	ld	ra,24(sp)
    80006d98:	00048513          	mv	a0,s1
    80006d9c:	00813483          	ld	s1,8(sp)
    80006da0:	02010113          	addi	sp,sp,32
    80006da4:	00000317          	auipc	t1,0x0
    80006da8:	3c830067          	jr	968(t1) # 8000716c <plic_complete>
    80006dac:	00006517          	auipc	a0,0x6
    80006db0:	1c450513          	addi	a0,a0,452 # 8000cf70 <tickslock>
    80006db4:	00001097          	auipc	ra,0x1
    80006db8:	498080e7          	jalr	1176(ra) # 8000824c <acquire>
    80006dbc:	00005717          	auipc	a4,0x5
    80006dc0:	dc870713          	addi	a4,a4,-568 # 8000bb84 <ticks>
    80006dc4:	00072783          	lw	a5,0(a4)
    80006dc8:	00006517          	auipc	a0,0x6
    80006dcc:	1a850513          	addi	a0,a0,424 # 8000cf70 <tickslock>
    80006dd0:	0017879b          	addiw	a5,a5,1
    80006dd4:	00f72023          	sw	a5,0(a4)
    80006dd8:	00001097          	auipc	ra,0x1
    80006ddc:	540080e7          	jalr	1344(ra) # 80008318 <release>
    80006de0:	f65ff06f          	j	80006d44 <kerneltrap+0x8c>
    80006de4:	00001097          	auipc	ra,0x1
    80006de8:	09c080e7          	jalr	156(ra) # 80007e80 <uartintr>
    80006dec:	fa5ff06f          	j	80006d90 <kerneltrap+0xd8>
    80006df0:	00003517          	auipc	a0,0x3
    80006df4:	87050513          	addi	a0,a0,-1936 # 80009660 <CONSOLE_STATUS+0x650>
    80006df8:	00000097          	auipc	ra,0x0
    80006dfc:	724080e7          	jalr	1828(ra) # 8000751c <panic>

0000000080006e00 <clockintr>:
    80006e00:	fe010113          	addi	sp,sp,-32
    80006e04:	00813823          	sd	s0,16(sp)
    80006e08:	00913423          	sd	s1,8(sp)
    80006e0c:	00113c23          	sd	ra,24(sp)
    80006e10:	02010413          	addi	s0,sp,32
    80006e14:	00006497          	auipc	s1,0x6
    80006e18:	15c48493          	addi	s1,s1,348 # 8000cf70 <tickslock>
    80006e1c:	00048513          	mv	a0,s1
    80006e20:	00001097          	auipc	ra,0x1
    80006e24:	42c080e7          	jalr	1068(ra) # 8000824c <acquire>
    80006e28:	00005717          	auipc	a4,0x5
    80006e2c:	d5c70713          	addi	a4,a4,-676 # 8000bb84 <ticks>
    80006e30:	00072783          	lw	a5,0(a4)
    80006e34:	01013403          	ld	s0,16(sp)
    80006e38:	01813083          	ld	ra,24(sp)
    80006e3c:	00048513          	mv	a0,s1
    80006e40:	0017879b          	addiw	a5,a5,1
    80006e44:	00813483          	ld	s1,8(sp)
    80006e48:	00f72023          	sw	a5,0(a4)
    80006e4c:	02010113          	addi	sp,sp,32
    80006e50:	00001317          	auipc	t1,0x1
    80006e54:	4c830067          	jr	1224(t1) # 80008318 <release>

0000000080006e58 <devintr>:
    80006e58:	142027f3          	csrr	a5,scause
    80006e5c:	00000513          	li	a0,0
    80006e60:	0007c463          	bltz	a5,80006e68 <devintr+0x10>
    80006e64:	00008067          	ret
    80006e68:	fe010113          	addi	sp,sp,-32
    80006e6c:	00813823          	sd	s0,16(sp)
    80006e70:	00113c23          	sd	ra,24(sp)
    80006e74:	00913423          	sd	s1,8(sp)
    80006e78:	02010413          	addi	s0,sp,32
    80006e7c:	0ff7f713          	andi	a4,a5,255
    80006e80:	00900693          	li	a3,9
    80006e84:	04d70c63          	beq	a4,a3,80006edc <devintr+0x84>
    80006e88:	fff00713          	li	a4,-1
    80006e8c:	03f71713          	slli	a4,a4,0x3f
    80006e90:	00170713          	addi	a4,a4,1
    80006e94:	00e78c63          	beq	a5,a4,80006eac <devintr+0x54>
    80006e98:	01813083          	ld	ra,24(sp)
    80006e9c:	01013403          	ld	s0,16(sp)
    80006ea0:	00813483          	ld	s1,8(sp)
    80006ea4:	02010113          	addi	sp,sp,32
    80006ea8:	00008067          	ret
    80006eac:	00000097          	auipc	ra,0x0
    80006eb0:	c8c080e7          	jalr	-884(ra) # 80006b38 <cpuid>
    80006eb4:	06050663          	beqz	a0,80006f20 <devintr+0xc8>
    80006eb8:	144027f3          	csrr	a5,sip
    80006ebc:	ffd7f793          	andi	a5,a5,-3
    80006ec0:	14479073          	csrw	sip,a5
    80006ec4:	01813083          	ld	ra,24(sp)
    80006ec8:	01013403          	ld	s0,16(sp)
    80006ecc:	00813483          	ld	s1,8(sp)
    80006ed0:	00200513          	li	a0,2
    80006ed4:	02010113          	addi	sp,sp,32
    80006ed8:	00008067          	ret
    80006edc:	00000097          	auipc	ra,0x0
    80006ee0:	258080e7          	jalr	600(ra) # 80007134 <plic_claim>
    80006ee4:	00a00793          	li	a5,10
    80006ee8:	00050493          	mv	s1,a0
    80006eec:	06f50663          	beq	a0,a5,80006f58 <devintr+0x100>
    80006ef0:	00100513          	li	a0,1
    80006ef4:	fa0482e3          	beqz	s1,80006e98 <devintr+0x40>
    80006ef8:	00048593          	mv	a1,s1
    80006efc:	00002517          	auipc	a0,0x2
    80006f00:	78450513          	addi	a0,a0,1924 # 80009680 <CONSOLE_STATUS+0x670>
    80006f04:	00000097          	auipc	ra,0x0
    80006f08:	674080e7          	jalr	1652(ra) # 80007578 <__printf>
    80006f0c:	00048513          	mv	a0,s1
    80006f10:	00000097          	auipc	ra,0x0
    80006f14:	25c080e7          	jalr	604(ra) # 8000716c <plic_complete>
    80006f18:	00100513          	li	a0,1
    80006f1c:	f7dff06f          	j	80006e98 <devintr+0x40>
    80006f20:	00006517          	auipc	a0,0x6
    80006f24:	05050513          	addi	a0,a0,80 # 8000cf70 <tickslock>
    80006f28:	00001097          	auipc	ra,0x1
    80006f2c:	324080e7          	jalr	804(ra) # 8000824c <acquire>
    80006f30:	00005717          	auipc	a4,0x5
    80006f34:	c5470713          	addi	a4,a4,-940 # 8000bb84 <ticks>
    80006f38:	00072783          	lw	a5,0(a4)
    80006f3c:	00006517          	auipc	a0,0x6
    80006f40:	03450513          	addi	a0,a0,52 # 8000cf70 <tickslock>
    80006f44:	0017879b          	addiw	a5,a5,1
    80006f48:	00f72023          	sw	a5,0(a4)
    80006f4c:	00001097          	auipc	ra,0x1
    80006f50:	3cc080e7          	jalr	972(ra) # 80008318 <release>
    80006f54:	f65ff06f          	j	80006eb8 <devintr+0x60>
    80006f58:	00001097          	auipc	ra,0x1
    80006f5c:	f28080e7          	jalr	-216(ra) # 80007e80 <uartintr>
    80006f60:	fadff06f          	j	80006f0c <devintr+0xb4>
	...

0000000080006f70 <kernelvec>:
    80006f70:	f0010113          	addi	sp,sp,-256
    80006f74:	00113023          	sd	ra,0(sp)
    80006f78:	00213423          	sd	sp,8(sp)
    80006f7c:	00313823          	sd	gp,16(sp)
    80006f80:	00413c23          	sd	tp,24(sp)
    80006f84:	02513023          	sd	t0,32(sp)
    80006f88:	02613423          	sd	t1,40(sp)
    80006f8c:	02713823          	sd	t2,48(sp)
    80006f90:	02813c23          	sd	s0,56(sp)
    80006f94:	04913023          	sd	s1,64(sp)
    80006f98:	04a13423          	sd	a0,72(sp)
    80006f9c:	04b13823          	sd	a1,80(sp)
    80006fa0:	04c13c23          	sd	a2,88(sp)
    80006fa4:	06d13023          	sd	a3,96(sp)
    80006fa8:	06e13423          	sd	a4,104(sp)
    80006fac:	06f13823          	sd	a5,112(sp)
    80006fb0:	07013c23          	sd	a6,120(sp)
    80006fb4:	09113023          	sd	a7,128(sp)
    80006fb8:	09213423          	sd	s2,136(sp)
    80006fbc:	09313823          	sd	s3,144(sp)
    80006fc0:	09413c23          	sd	s4,152(sp)
    80006fc4:	0b513023          	sd	s5,160(sp)
    80006fc8:	0b613423          	sd	s6,168(sp)
    80006fcc:	0b713823          	sd	s7,176(sp)
    80006fd0:	0b813c23          	sd	s8,184(sp)
    80006fd4:	0d913023          	sd	s9,192(sp)
    80006fd8:	0da13423          	sd	s10,200(sp)
    80006fdc:	0db13823          	sd	s11,208(sp)
    80006fe0:	0dc13c23          	sd	t3,216(sp)
    80006fe4:	0fd13023          	sd	t4,224(sp)
    80006fe8:	0fe13423          	sd	t5,232(sp)
    80006fec:	0ff13823          	sd	t6,240(sp)
    80006ff0:	cc9ff0ef          	jal	ra,80006cb8 <kerneltrap>
    80006ff4:	00013083          	ld	ra,0(sp)
    80006ff8:	00813103          	ld	sp,8(sp)
    80006ffc:	01013183          	ld	gp,16(sp)
    80007000:	02013283          	ld	t0,32(sp)
    80007004:	02813303          	ld	t1,40(sp)
    80007008:	03013383          	ld	t2,48(sp)
    8000700c:	03813403          	ld	s0,56(sp)
    80007010:	04013483          	ld	s1,64(sp)
    80007014:	04813503          	ld	a0,72(sp)
    80007018:	05013583          	ld	a1,80(sp)
    8000701c:	05813603          	ld	a2,88(sp)
    80007020:	06013683          	ld	a3,96(sp)
    80007024:	06813703          	ld	a4,104(sp)
    80007028:	07013783          	ld	a5,112(sp)
    8000702c:	07813803          	ld	a6,120(sp)
    80007030:	08013883          	ld	a7,128(sp)
    80007034:	08813903          	ld	s2,136(sp)
    80007038:	09013983          	ld	s3,144(sp)
    8000703c:	09813a03          	ld	s4,152(sp)
    80007040:	0a013a83          	ld	s5,160(sp)
    80007044:	0a813b03          	ld	s6,168(sp)
    80007048:	0b013b83          	ld	s7,176(sp)
    8000704c:	0b813c03          	ld	s8,184(sp)
    80007050:	0c013c83          	ld	s9,192(sp)
    80007054:	0c813d03          	ld	s10,200(sp)
    80007058:	0d013d83          	ld	s11,208(sp)
    8000705c:	0d813e03          	ld	t3,216(sp)
    80007060:	0e013e83          	ld	t4,224(sp)
    80007064:	0e813f03          	ld	t5,232(sp)
    80007068:	0f013f83          	ld	t6,240(sp)
    8000706c:	10010113          	addi	sp,sp,256
    80007070:	10200073          	sret
    80007074:	00000013          	nop
    80007078:	00000013          	nop
    8000707c:	00000013          	nop

0000000080007080 <timervec>:
    80007080:	34051573          	csrrw	a0,mscratch,a0
    80007084:	00b53023          	sd	a1,0(a0)
    80007088:	00c53423          	sd	a2,8(a0)
    8000708c:	00d53823          	sd	a3,16(a0)
    80007090:	01853583          	ld	a1,24(a0)
    80007094:	02053603          	ld	a2,32(a0)
    80007098:	0005b683          	ld	a3,0(a1)
    8000709c:	00c686b3          	add	a3,a3,a2
    800070a0:	00d5b023          	sd	a3,0(a1)
    800070a4:	00200593          	li	a1,2
    800070a8:	14459073          	csrw	sip,a1
    800070ac:	01053683          	ld	a3,16(a0)
    800070b0:	00853603          	ld	a2,8(a0)
    800070b4:	00053583          	ld	a1,0(a0)
    800070b8:	34051573          	csrrw	a0,mscratch,a0
    800070bc:	30200073          	mret

00000000800070c0 <plicinit>:
    800070c0:	ff010113          	addi	sp,sp,-16
    800070c4:	00813423          	sd	s0,8(sp)
    800070c8:	01010413          	addi	s0,sp,16
    800070cc:	00813403          	ld	s0,8(sp)
    800070d0:	0c0007b7          	lui	a5,0xc000
    800070d4:	00100713          	li	a4,1
    800070d8:	02e7a423          	sw	a4,40(a5) # c000028 <_entry-0x73ffffd8>
    800070dc:	00e7a223          	sw	a4,4(a5)
    800070e0:	01010113          	addi	sp,sp,16
    800070e4:	00008067          	ret

00000000800070e8 <plicinithart>:
    800070e8:	ff010113          	addi	sp,sp,-16
    800070ec:	00813023          	sd	s0,0(sp)
    800070f0:	00113423          	sd	ra,8(sp)
    800070f4:	01010413          	addi	s0,sp,16
    800070f8:	00000097          	auipc	ra,0x0
    800070fc:	a40080e7          	jalr	-1472(ra) # 80006b38 <cpuid>
    80007100:	0085171b          	slliw	a4,a0,0x8
    80007104:	0c0027b7          	lui	a5,0xc002
    80007108:	00e787b3          	add	a5,a5,a4
    8000710c:	40200713          	li	a4,1026
    80007110:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>
    80007114:	00813083          	ld	ra,8(sp)
    80007118:	00013403          	ld	s0,0(sp)
    8000711c:	00d5151b          	slliw	a0,a0,0xd
    80007120:	0c2017b7          	lui	a5,0xc201
    80007124:	00a78533          	add	a0,a5,a0
    80007128:	00052023          	sw	zero,0(a0)
    8000712c:	01010113          	addi	sp,sp,16
    80007130:	00008067          	ret

0000000080007134 <plic_claim>:
    80007134:	ff010113          	addi	sp,sp,-16
    80007138:	00813023          	sd	s0,0(sp)
    8000713c:	00113423          	sd	ra,8(sp)
    80007140:	01010413          	addi	s0,sp,16
    80007144:	00000097          	auipc	ra,0x0
    80007148:	9f4080e7          	jalr	-1548(ra) # 80006b38 <cpuid>
    8000714c:	00813083          	ld	ra,8(sp)
    80007150:	00013403          	ld	s0,0(sp)
    80007154:	00d5151b          	slliw	a0,a0,0xd
    80007158:	0c2017b7          	lui	a5,0xc201
    8000715c:	00a78533          	add	a0,a5,a0
    80007160:	00452503          	lw	a0,4(a0)
    80007164:	01010113          	addi	sp,sp,16
    80007168:	00008067          	ret

000000008000716c <plic_complete>:
    8000716c:	fe010113          	addi	sp,sp,-32
    80007170:	00813823          	sd	s0,16(sp)
    80007174:	00913423          	sd	s1,8(sp)
    80007178:	00113c23          	sd	ra,24(sp)
    8000717c:	02010413          	addi	s0,sp,32
    80007180:	00050493          	mv	s1,a0
    80007184:	00000097          	auipc	ra,0x0
    80007188:	9b4080e7          	jalr	-1612(ra) # 80006b38 <cpuid>
    8000718c:	01813083          	ld	ra,24(sp)
    80007190:	01013403          	ld	s0,16(sp)
    80007194:	00d5179b          	slliw	a5,a0,0xd
    80007198:	0c201737          	lui	a4,0xc201
    8000719c:	00f707b3          	add	a5,a4,a5
    800071a0:	0097a223          	sw	s1,4(a5) # c201004 <_entry-0x73dfeffc>
    800071a4:	00813483          	ld	s1,8(sp)
    800071a8:	02010113          	addi	sp,sp,32
    800071ac:	00008067          	ret

00000000800071b0 <consolewrite>:
    800071b0:	fb010113          	addi	sp,sp,-80
    800071b4:	04813023          	sd	s0,64(sp)
    800071b8:	04113423          	sd	ra,72(sp)
    800071bc:	02913c23          	sd	s1,56(sp)
    800071c0:	03213823          	sd	s2,48(sp)
    800071c4:	03313423          	sd	s3,40(sp)
    800071c8:	03413023          	sd	s4,32(sp)
    800071cc:	01513c23          	sd	s5,24(sp)
    800071d0:	05010413          	addi	s0,sp,80
    800071d4:	06c05c63          	blez	a2,8000724c <consolewrite+0x9c>
    800071d8:	00060993          	mv	s3,a2
    800071dc:	00050a13          	mv	s4,a0
    800071e0:	00058493          	mv	s1,a1
    800071e4:	00000913          	li	s2,0
    800071e8:	fff00a93          	li	s5,-1
    800071ec:	01c0006f          	j	80007208 <consolewrite+0x58>
    800071f0:	fbf44503          	lbu	a0,-65(s0)
    800071f4:	0019091b          	addiw	s2,s2,1
    800071f8:	00148493          	addi	s1,s1,1
    800071fc:	00001097          	auipc	ra,0x1
    80007200:	a9c080e7          	jalr	-1380(ra) # 80007c98 <uartputc>
    80007204:	03298063          	beq	s3,s2,80007224 <consolewrite+0x74>
    80007208:	00048613          	mv	a2,s1
    8000720c:	00100693          	li	a3,1
    80007210:	000a0593          	mv	a1,s4
    80007214:	fbf40513          	addi	a0,s0,-65
    80007218:	00000097          	auipc	ra,0x0
    8000721c:	9d8080e7          	jalr	-1576(ra) # 80006bf0 <either_copyin>
    80007220:	fd5518e3          	bne	a0,s5,800071f0 <consolewrite+0x40>
    80007224:	04813083          	ld	ra,72(sp)
    80007228:	04013403          	ld	s0,64(sp)
    8000722c:	03813483          	ld	s1,56(sp)
    80007230:	02813983          	ld	s3,40(sp)
    80007234:	02013a03          	ld	s4,32(sp)
    80007238:	01813a83          	ld	s5,24(sp)
    8000723c:	00090513          	mv	a0,s2
    80007240:	03013903          	ld	s2,48(sp)
    80007244:	05010113          	addi	sp,sp,80
    80007248:	00008067          	ret
    8000724c:	00000913          	li	s2,0
    80007250:	fd5ff06f          	j	80007224 <consolewrite+0x74>

0000000080007254 <consoleread>:
    80007254:	f9010113          	addi	sp,sp,-112
    80007258:	06813023          	sd	s0,96(sp)
    8000725c:	04913c23          	sd	s1,88(sp)
    80007260:	05213823          	sd	s2,80(sp)
    80007264:	05313423          	sd	s3,72(sp)
    80007268:	05413023          	sd	s4,64(sp)
    8000726c:	03513c23          	sd	s5,56(sp)
    80007270:	03613823          	sd	s6,48(sp)
    80007274:	03713423          	sd	s7,40(sp)
    80007278:	03813023          	sd	s8,32(sp)
    8000727c:	06113423          	sd	ra,104(sp)
    80007280:	01913c23          	sd	s9,24(sp)
    80007284:	07010413          	addi	s0,sp,112
    80007288:	00060b93          	mv	s7,a2
    8000728c:	00050913          	mv	s2,a0
    80007290:	00058c13          	mv	s8,a1
    80007294:	00060b1b          	sext.w	s6,a2
    80007298:	00006497          	auipc	s1,0x6
    8000729c:	d0048493          	addi	s1,s1,-768 # 8000cf98 <cons>
    800072a0:	00400993          	li	s3,4
    800072a4:	fff00a13          	li	s4,-1
    800072a8:	00a00a93          	li	s5,10
    800072ac:	05705e63          	blez	s7,80007308 <consoleread+0xb4>
    800072b0:	09c4a703          	lw	a4,156(s1)
    800072b4:	0984a783          	lw	a5,152(s1)
    800072b8:	0007071b          	sext.w	a4,a4
    800072bc:	08e78463          	beq	a5,a4,80007344 <consoleread+0xf0>
    800072c0:	07f7f713          	andi	a4,a5,127
    800072c4:	00e48733          	add	a4,s1,a4
    800072c8:	01874703          	lbu	a4,24(a4) # c201018 <_entry-0x73dfefe8>
    800072cc:	0017869b          	addiw	a3,a5,1
    800072d0:	08d4ac23          	sw	a3,152(s1)
    800072d4:	00070c9b          	sext.w	s9,a4
    800072d8:	0b370663          	beq	a4,s3,80007384 <consoleread+0x130>
    800072dc:	00100693          	li	a3,1
    800072e0:	f9f40613          	addi	a2,s0,-97
    800072e4:	000c0593          	mv	a1,s8
    800072e8:	00090513          	mv	a0,s2
    800072ec:	f8e40fa3          	sb	a4,-97(s0)
    800072f0:	00000097          	auipc	ra,0x0
    800072f4:	8b4080e7          	jalr	-1868(ra) # 80006ba4 <either_copyout>
    800072f8:	01450863          	beq	a0,s4,80007308 <consoleread+0xb4>
    800072fc:	001c0c13          	addi	s8,s8,1
    80007300:	fffb8b9b          	addiw	s7,s7,-1
    80007304:	fb5c94e3          	bne	s9,s5,800072ac <consoleread+0x58>
    80007308:	000b851b          	sext.w	a0,s7
    8000730c:	06813083          	ld	ra,104(sp)
    80007310:	06013403          	ld	s0,96(sp)
    80007314:	05813483          	ld	s1,88(sp)
    80007318:	05013903          	ld	s2,80(sp)
    8000731c:	04813983          	ld	s3,72(sp)
    80007320:	04013a03          	ld	s4,64(sp)
    80007324:	03813a83          	ld	s5,56(sp)
    80007328:	02813b83          	ld	s7,40(sp)
    8000732c:	02013c03          	ld	s8,32(sp)
    80007330:	01813c83          	ld	s9,24(sp)
    80007334:	40ab053b          	subw	a0,s6,a0
    80007338:	03013b03          	ld	s6,48(sp)
    8000733c:	07010113          	addi	sp,sp,112
    80007340:	00008067          	ret
    80007344:	00001097          	auipc	ra,0x1
    80007348:	1d8080e7          	jalr	472(ra) # 8000851c <push_on>
    8000734c:	0984a703          	lw	a4,152(s1)
    80007350:	09c4a783          	lw	a5,156(s1)
    80007354:	0007879b          	sext.w	a5,a5
    80007358:	fef70ce3          	beq	a4,a5,80007350 <consoleread+0xfc>
    8000735c:	00001097          	auipc	ra,0x1
    80007360:	234080e7          	jalr	564(ra) # 80008590 <pop_on>
    80007364:	0984a783          	lw	a5,152(s1)
    80007368:	07f7f713          	andi	a4,a5,127
    8000736c:	00e48733          	add	a4,s1,a4
    80007370:	01874703          	lbu	a4,24(a4)
    80007374:	0017869b          	addiw	a3,a5,1
    80007378:	08d4ac23          	sw	a3,152(s1)
    8000737c:	00070c9b          	sext.w	s9,a4
    80007380:	f5371ee3          	bne	a4,s3,800072dc <consoleread+0x88>
    80007384:	000b851b          	sext.w	a0,s7
    80007388:	f96bf2e3          	bgeu	s7,s6,8000730c <consoleread+0xb8>
    8000738c:	08f4ac23          	sw	a5,152(s1)
    80007390:	f7dff06f          	j	8000730c <consoleread+0xb8>

0000000080007394 <consputc>:
    80007394:	10000793          	li	a5,256
    80007398:	00f50663          	beq	a0,a5,800073a4 <consputc+0x10>
    8000739c:	00001317          	auipc	t1,0x1
    800073a0:	9f430067          	jr	-1548(t1) # 80007d90 <uartputc_sync>
    800073a4:	ff010113          	addi	sp,sp,-16
    800073a8:	00113423          	sd	ra,8(sp)
    800073ac:	00813023          	sd	s0,0(sp)
    800073b0:	01010413          	addi	s0,sp,16
    800073b4:	00800513          	li	a0,8
    800073b8:	00001097          	auipc	ra,0x1
    800073bc:	9d8080e7          	jalr	-1576(ra) # 80007d90 <uartputc_sync>
    800073c0:	02000513          	li	a0,32
    800073c4:	00001097          	auipc	ra,0x1
    800073c8:	9cc080e7          	jalr	-1588(ra) # 80007d90 <uartputc_sync>
    800073cc:	00013403          	ld	s0,0(sp)
    800073d0:	00813083          	ld	ra,8(sp)
    800073d4:	00800513          	li	a0,8
    800073d8:	01010113          	addi	sp,sp,16
    800073dc:	00001317          	auipc	t1,0x1
    800073e0:	9b430067          	jr	-1612(t1) # 80007d90 <uartputc_sync>

00000000800073e4 <consoleintr>:
    800073e4:	fe010113          	addi	sp,sp,-32
    800073e8:	00813823          	sd	s0,16(sp)
    800073ec:	00913423          	sd	s1,8(sp)
    800073f0:	01213023          	sd	s2,0(sp)
    800073f4:	00113c23          	sd	ra,24(sp)
    800073f8:	02010413          	addi	s0,sp,32
    800073fc:	00006917          	auipc	s2,0x6
    80007400:	b9c90913          	addi	s2,s2,-1124 # 8000cf98 <cons>
    80007404:	00050493          	mv	s1,a0
    80007408:	00090513          	mv	a0,s2
    8000740c:	00001097          	auipc	ra,0x1
    80007410:	e40080e7          	jalr	-448(ra) # 8000824c <acquire>
    80007414:	02048c63          	beqz	s1,8000744c <consoleintr+0x68>
    80007418:	0a092783          	lw	a5,160(s2)
    8000741c:	09892703          	lw	a4,152(s2)
    80007420:	07f00693          	li	a3,127
    80007424:	40e7873b          	subw	a4,a5,a4
    80007428:	02e6e263          	bltu	a3,a4,8000744c <consoleintr+0x68>
    8000742c:	00d00713          	li	a4,13
    80007430:	04e48063          	beq	s1,a4,80007470 <consoleintr+0x8c>
    80007434:	07f7f713          	andi	a4,a5,127
    80007438:	00e90733          	add	a4,s2,a4
    8000743c:	0017879b          	addiw	a5,a5,1
    80007440:	0af92023          	sw	a5,160(s2)
    80007444:	00970c23          	sb	s1,24(a4)
    80007448:	08f92e23          	sw	a5,156(s2)
    8000744c:	01013403          	ld	s0,16(sp)
    80007450:	01813083          	ld	ra,24(sp)
    80007454:	00813483          	ld	s1,8(sp)
    80007458:	00013903          	ld	s2,0(sp)
    8000745c:	00006517          	auipc	a0,0x6
    80007460:	b3c50513          	addi	a0,a0,-1220 # 8000cf98 <cons>
    80007464:	02010113          	addi	sp,sp,32
    80007468:	00001317          	auipc	t1,0x1
    8000746c:	eb030067          	jr	-336(t1) # 80008318 <release>
    80007470:	00a00493          	li	s1,10
    80007474:	fc1ff06f          	j	80007434 <consoleintr+0x50>

0000000080007478 <consoleinit>:
    80007478:	fe010113          	addi	sp,sp,-32
    8000747c:	00113c23          	sd	ra,24(sp)
    80007480:	00813823          	sd	s0,16(sp)
    80007484:	00913423          	sd	s1,8(sp)
    80007488:	02010413          	addi	s0,sp,32
    8000748c:	00006497          	auipc	s1,0x6
    80007490:	b0c48493          	addi	s1,s1,-1268 # 8000cf98 <cons>
    80007494:	00048513          	mv	a0,s1
    80007498:	00002597          	auipc	a1,0x2
    8000749c:	24058593          	addi	a1,a1,576 # 800096d8 <CONSOLE_STATUS+0x6c8>
    800074a0:	00001097          	auipc	ra,0x1
    800074a4:	d88080e7          	jalr	-632(ra) # 80008228 <initlock>
    800074a8:	00000097          	auipc	ra,0x0
    800074ac:	7ac080e7          	jalr	1964(ra) # 80007c54 <uartinit>
    800074b0:	01813083          	ld	ra,24(sp)
    800074b4:	01013403          	ld	s0,16(sp)
    800074b8:	00000797          	auipc	a5,0x0
    800074bc:	d9c78793          	addi	a5,a5,-612 # 80007254 <consoleread>
    800074c0:	0af4bc23          	sd	a5,184(s1)
    800074c4:	00000797          	auipc	a5,0x0
    800074c8:	cec78793          	addi	a5,a5,-788 # 800071b0 <consolewrite>
    800074cc:	0cf4b023          	sd	a5,192(s1)
    800074d0:	00813483          	ld	s1,8(sp)
    800074d4:	02010113          	addi	sp,sp,32
    800074d8:	00008067          	ret

00000000800074dc <console_read>:
    800074dc:	ff010113          	addi	sp,sp,-16
    800074e0:	00813423          	sd	s0,8(sp)
    800074e4:	01010413          	addi	s0,sp,16
    800074e8:	00813403          	ld	s0,8(sp)
    800074ec:	00006317          	auipc	t1,0x6
    800074f0:	b6433303          	ld	t1,-1180(t1) # 8000d050 <devsw+0x10>
    800074f4:	01010113          	addi	sp,sp,16
    800074f8:	00030067          	jr	t1

00000000800074fc <console_write>:
    800074fc:	ff010113          	addi	sp,sp,-16
    80007500:	00813423          	sd	s0,8(sp)
    80007504:	01010413          	addi	s0,sp,16
    80007508:	00813403          	ld	s0,8(sp)
    8000750c:	00006317          	auipc	t1,0x6
    80007510:	b4c33303          	ld	t1,-1204(t1) # 8000d058 <devsw+0x18>
    80007514:	01010113          	addi	sp,sp,16
    80007518:	00030067          	jr	t1

000000008000751c <panic>:
    8000751c:	fe010113          	addi	sp,sp,-32
    80007520:	00113c23          	sd	ra,24(sp)
    80007524:	00813823          	sd	s0,16(sp)
    80007528:	00913423          	sd	s1,8(sp)
    8000752c:	02010413          	addi	s0,sp,32
    80007530:	00050493          	mv	s1,a0
    80007534:	00002517          	auipc	a0,0x2
    80007538:	1ac50513          	addi	a0,a0,428 # 800096e0 <CONSOLE_STATUS+0x6d0>
    8000753c:	00006797          	auipc	a5,0x6
    80007540:	ba07ae23          	sw	zero,-1092(a5) # 8000d0f8 <pr+0x18>
    80007544:	00000097          	auipc	ra,0x0
    80007548:	034080e7          	jalr	52(ra) # 80007578 <__printf>
    8000754c:	00048513          	mv	a0,s1
    80007550:	00000097          	auipc	ra,0x0
    80007554:	028080e7          	jalr	40(ra) # 80007578 <__printf>
    80007558:	00002517          	auipc	a0,0x2
    8000755c:	f1050513          	addi	a0,a0,-240 # 80009468 <CONSOLE_STATUS+0x458>
    80007560:	00000097          	auipc	ra,0x0
    80007564:	018080e7          	jalr	24(ra) # 80007578 <__printf>
    80007568:	00100793          	li	a5,1
    8000756c:	00004717          	auipc	a4,0x4
    80007570:	60f72e23          	sw	a5,1564(a4) # 8000bb88 <panicked>
    80007574:	0000006f          	j	80007574 <panic+0x58>

0000000080007578 <__printf>:
    80007578:	f3010113          	addi	sp,sp,-208
    8000757c:	08813023          	sd	s0,128(sp)
    80007580:	07313423          	sd	s3,104(sp)
    80007584:	09010413          	addi	s0,sp,144
    80007588:	05813023          	sd	s8,64(sp)
    8000758c:	08113423          	sd	ra,136(sp)
    80007590:	06913c23          	sd	s1,120(sp)
    80007594:	07213823          	sd	s2,112(sp)
    80007598:	07413023          	sd	s4,96(sp)
    8000759c:	05513c23          	sd	s5,88(sp)
    800075a0:	05613823          	sd	s6,80(sp)
    800075a4:	05713423          	sd	s7,72(sp)
    800075a8:	03913c23          	sd	s9,56(sp)
    800075ac:	03a13823          	sd	s10,48(sp)
    800075b0:	03b13423          	sd	s11,40(sp)
    800075b4:	00006317          	auipc	t1,0x6
    800075b8:	b2c30313          	addi	t1,t1,-1236 # 8000d0e0 <pr>
    800075bc:	01832c03          	lw	s8,24(t1)
    800075c0:	00b43423          	sd	a1,8(s0)
    800075c4:	00c43823          	sd	a2,16(s0)
    800075c8:	00d43c23          	sd	a3,24(s0)
    800075cc:	02e43023          	sd	a4,32(s0)
    800075d0:	02f43423          	sd	a5,40(s0)
    800075d4:	03043823          	sd	a6,48(s0)
    800075d8:	03143c23          	sd	a7,56(s0)
    800075dc:	00050993          	mv	s3,a0
    800075e0:	4a0c1663          	bnez	s8,80007a8c <__printf+0x514>
    800075e4:	60098c63          	beqz	s3,80007bfc <__printf+0x684>
    800075e8:	0009c503          	lbu	a0,0(s3)
    800075ec:	00840793          	addi	a5,s0,8
    800075f0:	f6f43c23          	sd	a5,-136(s0)
    800075f4:	00000493          	li	s1,0
    800075f8:	22050063          	beqz	a0,80007818 <__printf+0x2a0>
    800075fc:	00002a37          	lui	s4,0x2
    80007600:	00018ab7          	lui	s5,0x18
    80007604:	000f4b37          	lui	s6,0xf4
    80007608:	00989bb7          	lui	s7,0x989
    8000760c:	70fa0a13          	addi	s4,s4,1807 # 270f <_entry-0x7fffd8f1>
    80007610:	69fa8a93          	addi	s5,s5,1695 # 1869f <_entry-0x7ffe7961>
    80007614:	23fb0b13          	addi	s6,s6,575 # f423f <_entry-0x7ff0bdc1>
    80007618:	67fb8b93          	addi	s7,s7,1663 # 98967f <_entry-0x7f676981>
    8000761c:	00148c9b          	addiw	s9,s1,1
    80007620:	02500793          	li	a5,37
    80007624:	01998933          	add	s2,s3,s9
    80007628:	38f51263          	bne	a0,a5,800079ac <__printf+0x434>
    8000762c:	00094783          	lbu	a5,0(s2)
    80007630:	00078c9b          	sext.w	s9,a5
    80007634:	1e078263          	beqz	a5,80007818 <__printf+0x2a0>
    80007638:	0024849b          	addiw	s1,s1,2
    8000763c:	07000713          	li	a4,112
    80007640:	00998933          	add	s2,s3,s1
    80007644:	38e78a63          	beq	a5,a4,800079d8 <__printf+0x460>
    80007648:	20f76863          	bltu	a4,a5,80007858 <__printf+0x2e0>
    8000764c:	42a78863          	beq	a5,a0,80007a7c <__printf+0x504>
    80007650:	06400713          	li	a4,100
    80007654:	40e79663          	bne	a5,a4,80007a60 <__printf+0x4e8>
    80007658:	f7843783          	ld	a5,-136(s0)
    8000765c:	0007a603          	lw	a2,0(a5)
    80007660:	00878793          	addi	a5,a5,8
    80007664:	f6f43c23          	sd	a5,-136(s0)
    80007668:	42064a63          	bltz	a2,80007a9c <__printf+0x524>
    8000766c:	00a00713          	li	a4,10
    80007670:	02e677bb          	remuw	a5,a2,a4
    80007674:	00002d97          	auipc	s11,0x2
    80007678:	094d8d93          	addi	s11,s11,148 # 80009708 <digits>
    8000767c:	00900593          	li	a1,9
    80007680:	0006051b          	sext.w	a0,a2
    80007684:	00000c93          	li	s9,0
    80007688:	02079793          	slli	a5,a5,0x20
    8000768c:	0207d793          	srli	a5,a5,0x20
    80007690:	00fd87b3          	add	a5,s11,a5
    80007694:	0007c783          	lbu	a5,0(a5)
    80007698:	02e656bb          	divuw	a3,a2,a4
    8000769c:	f8f40023          	sb	a5,-128(s0)
    800076a0:	14c5d863          	bge	a1,a2,800077f0 <__printf+0x278>
    800076a4:	06300593          	li	a1,99
    800076a8:	00100c93          	li	s9,1
    800076ac:	02e6f7bb          	remuw	a5,a3,a4
    800076b0:	02079793          	slli	a5,a5,0x20
    800076b4:	0207d793          	srli	a5,a5,0x20
    800076b8:	00fd87b3          	add	a5,s11,a5
    800076bc:	0007c783          	lbu	a5,0(a5)
    800076c0:	02e6d73b          	divuw	a4,a3,a4
    800076c4:	f8f400a3          	sb	a5,-127(s0)
    800076c8:	12a5f463          	bgeu	a1,a0,800077f0 <__printf+0x278>
    800076cc:	00a00693          	li	a3,10
    800076d0:	00900593          	li	a1,9
    800076d4:	02d777bb          	remuw	a5,a4,a3
    800076d8:	02079793          	slli	a5,a5,0x20
    800076dc:	0207d793          	srli	a5,a5,0x20
    800076e0:	00fd87b3          	add	a5,s11,a5
    800076e4:	0007c503          	lbu	a0,0(a5)
    800076e8:	02d757bb          	divuw	a5,a4,a3
    800076ec:	f8a40123          	sb	a0,-126(s0)
    800076f0:	48e5f263          	bgeu	a1,a4,80007b74 <__printf+0x5fc>
    800076f4:	06300513          	li	a0,99
    800076f8:	02d7f5bb          	remuw	a1,a5,a3
    800076fc:	02059593          	slli	a1,a1,0x20
    80007700:	0205d593          	srli	a1,a1,0x20
    80007704:	00bd85b3          	add	a1,s11,a1
    80007708:	0005c583          	lbu	a1,0(a1)
    8000770c:	02d7d7bb          	divuw	a5,a5,a3
    80007710:	f8b401a3          	sb	a1,-125(s0)
    80007714:	48e57263          	bgeu	a0,a4,80007b98 <__printf+0x620>
    80007718:	3e700513          	li	a0,999
    8000771c:	02d7f5bb          	remuw	a1,a5,a3
    80007720:	02059593          	slli	a1,a1,0x20
    80007724:	0205d593          	srli	a1,a1,0x20
    80007728:	00bd85b3          	add	a1,s11,a1
    8000772c:	0005c583          	lbu	a1,0(a1)
    80007730:	02d7d7bb          	divuw	a5,a5,a3
    80007734:	f8b40223          	sb	a1,-124(s0)
    80007738:	46e57663          	bgeu	a0,a4,80007ba4 <__printf+0x62c>
    8000773c:	02d7f5bb          	remuw	a1,a5,a3
    80007740:	02059593          	slli	a1,a1,0x20
    80007744:	0205d593          	srli	a1,a1,0x20
    80007748:	00bd85b3          	add	a1,s11,a1
    8000774c:	0005c583          	lbu	a1,0(a1)
    80007750:	02d7d7bb          	divuw	a5,a5,a3
    80007754:	f8b402a3          	sb	a1,-123(s0)
    80007758:	46ea7863          	bgeu	s4,a4,80007bc8 <__printf+0x650>
    8000775c:	02d7f5bb          	remuw	a1,a5,a3
    80007760:	02059593          	slli	a1,a1,0x20
    80007764:	0205d593          	srli	a1,a1,0x20
    80007768:	00bd85b3          	add	a1,s11,a1
    8000776c:	0005c583          	lbu	a1,0(a1)
    80007770:	02d7d7bb          	divuw	a5,a5,a3
    80007774:	f8b40323          	sb	a1,-122(s0)
    80007778:	3eeaf863          	bgeu	s5,a4,80007b68 <__printf+0x5f0>
    8000777c:	02d7f5bb          	remuw	a1,a5,a3
    80007780:	02059593          	slli	a1,a1,0x20
    80007784:	0205d593          	srli	a1,a1,0x20
    80007788:	00bd85b3          	add	a1,s11,a1
    8000778c:	0005c583          	lbu	a1,0(a1)
    80007790:	02d7d7bb          	divuw	a5,a5,a3
    80007794:	f8b403a3          	sb	a1,-121(s0)
    80007798:	42eb7e63          	bgeu	s6,a4,80007bd4 <__printf+0x65c>
    8000779c:	02d7f5bb          	remuw	a1,a5,a3
    800077a0:	02059593          	slli	a1,a1,0x20
    800077a4:	0205d593          	srli	a1,a1,0x20
    800077a8:	00bd85b3          	add	a1,s11,a1
    800077ac:	0005c583          	lbu	a1,0(a1)
    800077b0:	02d7d7bb          	divuw	a5,a5,a3
    800077b4:	f8b40423          	sb	a1,-120(s0)
    800077b8:	42ebfc63          	bgeu	s7,a4,80007bf0 <__printf+0x678>
    800077bc:	02079793          	slli	a5,a5,0x20
    800077c0:	0207d793          	srli	a5,a5,0x20
    800077c4:	00fd8db3          	add	s11,s11,a5
    800077c8:	000dc703          	lbu	a4,0(s11)
    800077cc:	00a00793          	li	a5,10
    800077d0:	00900c93          	li	s9,9
    800077d4:	f8e404a3          	sb	a4,-119(s0)
    800077d8:	00065c63          	bgez	a2,800077f0 <__printf+0x278>
    800077dc:	f9040713          	addi	a4,s0,-112
    800077e0:	00f70733          	add	a4,a4,a5
    800077e4:	02d00693          	li	a3,45
    800077e8:	fed70823          	sb	a3,-16(a4)
    800077ec:	00078c93          	mv	s9,a5
    800077f0:	f8040793          	addi	a5,s0,-128
    800077f4:	01978cb3          	add	s9,a5,s9
    800077f8:	f7f40d13          	addi	s10,s0,-129
    800077fc:	000cc503          	lbu	a0,0(s9)
    80007800:	fffc8c93          	addi	s9,s9,-1
    80007804:	00000097          	auipc	ra,0x0
    80007808:	b90080e7          	jalr	-1136(ra) # 80007394 <consputc>
    8000780c:	ffac98e3          	bne	s9,s10,800077fc <__printf+0x284>
    80007810:	00094503          	lbu	a0,0(s2)
    80007814:	e00514e3          	bnez	a0,8000761c <__printf+0xa4>
    80007818:	1a0c1663          	bnez	s8,800079c4 <__printf+0x44c>
    8000781c:	08813083          	ld	ra,136(sp)
    80007820:	08013403          	ld	s0,128(sp)
    80007824:	07813483          	ld	s1,120(sp)
    80007828:	07013903          	ld	s2,112(sp)
    8000782c:	06813983          	ld	s3,104(sp)
    80007830:	06013a03          	ld	s4,96(sp)
    80007834:	05813a83          	ld	s5,88(sp)
    80007838:	05013b03          	ld	s6,80(sp)
    8000783c:	04813b83          	ld	s7,72(sp)
    80007840:	04013c03          	ld	s8,64(sp)
    80007844:	03813c83          	ld	s9,56(sp)
    80007848:	03013d03          	ld	s10,48(sp)
    8000784c:	02813d83          	ld	s11,40(sp)
    80007850:	0d010113          	addi	sp,sp,208
    80007854:	00008067          	ret
    80007858:	07300713          	li	a4,115
    8000785c:	1ce78a63          	beq	a5,a4,80007a30 <__printf+0x4b8>
    80007860:	07800713          	li	a4,120
    80007864:	1ee79e63          	bne	a5,a4,80007a60 <__printf+0x4e8>
    80007868:	f7843783          	ld	a5,-136(s0)
    8000786c:	0007a703          	lw	a4,0(a5)
    80007870:	00878793          	addi	a5,a5,8
    80007874:	f6f43c23          	sd	a5,-136(s0)
    80007878:	28074263          	bltz	a4,80007afc <__printf+0x584>
    8000787c:	00002d97          	auipc	s11,0x2
    80007880:	e8cd8d93          	addi	s11,s11,-372 # 80009708 <digits>
    80007884:	00f77793          	andi	a5,a4,15
    80007888:	00fd87b3          	add	a5,s11,a5
    8000788c:	0007c683          	lbu	a3,0(a5)
    80007890:	00f00613          	li	a2,15
    80007894:	0007079b          	sext.w	a5,a4
    80007898:	f8d40023          	sb	a3,-128(s0)
    8000789c:	0047559b          	srliw	a1,a4,0x4
    800078a0:	0047569b          	srliw	a3,a4,0x4
    800078a4:	00000c93          	li	s9,0
    800078a8:	0ee65063          	bge	a2,a4,80007988 <__printf+0x410>
    800078ac:	00f6f693          	andi	a3,a3,15
    800078b0:	00dd86b3          	add	a3,s11,a3
    800078b4:	0006c683          	lbu	a3,0(a3) # 2004000 <_entry-0x7dffc000>
    800078b8:	0087d79b          	srliw	a5,a5,0x8
    800078bc:	00100c93          	li	s9,1
    800078c0:	f8d400a3          	sb	a3,-127(s0)
    800078c4:	0cb67263          	bgeu	a2,a1,80007988 <__printf+0x410>
    800078c8:	00f7f693          	andi	a3,a5,15
    800078cc:	00dd86b3          	add	a3,s11,a3
    800078d0:	0006c583          	lbu	a1,0(a3)
    800078d4:	00f00613          	li	a2,15
    800078d8:	0047d69b          	srliw	a3,a5,0x4
    800078dc:	f8b40123          	sb	a1,-126(s0)
    800078e0:	0047d593          	srli	a1,a5,0x4
    800078e4:	28f67e63          	bgeu	a2,a5,80007b80 <__printf+0x608>
    800078e8:	00f6f693          	andi	a3,a3,15
    800078ec:	00dd86b3          	add	a3,s11,a3
    800078f0:	0006c503          	lbu	a0,0(a3)
    800078f4:	0087d813          	srli	a6,a5,0x8
    800078f8:	0087d69b          	srliw	a3,a5,0x8
    800078fc:	f8a401a3          	sb	a0,-125(s0)
    80007900:	28b67663          	bgeu	a2,a1,80007b8c <__printf+0x614>
    80007904:	00f6f693          	andi	a3,a3,15
    80007908:	00dd86b3          	add	a3,s11,a3
    8000790c:	0006c583          	lbu	a1,0(a3)
    80007910:	00c7d513          	srli	a0,a5,0xc
    80007914:	00c7d69b          	srliw	a3,a5,0xc
    80007918:	f8b40223          	sb	a1,-124(s0)
    8000791c:	29067a63          	bgeu	a2,a6,80007bb0 <__printf+0x638>
    80007920:	00f6f693          	andi	a3,a3,15
    80007924:	00dd86b3          	add	a3,s11,a3
    80007928:	0006c583          	lbu	a1,0(a3)
    8000792c:	0107d813          	srli	a6,a5,0x10
    80007930:	0107d69b          	srliw	a3,a5,0x10
    80007934:	f8b402a3          	sb	a1,-123(s0)
    80007938:	28a67263          	bgeu	a2,a0,80007bbc <__printf+0x644>
    8000793c:	00f6f693          	andi	a3,a3,15
    80007940:	00dd86b3          	add	a3,s11,a3
    80007944:	0006c683          	lbu	a3,0(a3)
    80007948:	0147d79b          	srliw	a5,a5,0x14
    8000794c:	f8d40323          	sb	a3,-122(s0)
    80007950:	21067663          	bgeu	a2,a6,80007b5c <__printf+0x5e4>
    80007954:	02079793          	slli	a5,a5,0x20
    80007958:	0207d793          	srli	a5,a5,0x20
    8000795c:	00fd8db3          	add	s11,s11,a5
    80007960:	000dc683          	lbu	a3,0(s11)
    80007964:	00800793          	li	a5,8
    80007968:	00700c93          	li	s9,7
    8000796c:	f8d403a3          	sb	a3,-121(s0)
    80007970:	00075c63          	bgez	a4,80007988 <__printf+0x410>
    80007974:	f9040713          	addi	a4,s0,-112
    80007978:	00f70733          	add	a4,a4,a5
    8000797c:	02d00693          	li	a3,45
    80007980:	fed70823          	sb	a3,-16(a4)
    80007984:	00078c93          	mv	s9,a5
    80007988:	f8040793          	addi	a5,s0,-128
    8000798c:	01978cb3          	add	s9,a5,s9
    80007990:	f7f40d13          	addi	s10,s0,-129
    80007994:	000cc503          	lbu	a0,0(s9)
    80007998:	fffc8c93          	addi	s9,s9,-1
    8000799c:	00000097          	auipc	ra,0x0
    800079a0:	9f8080e7          	jalr	-1544(ra) # 80007394 <consputc>
    800079a4:	ff9d18e3          	bne	s10,s9,80007994 <__printf+0x41c>
    800079a8:	0100006f          	j	800079b8 <__printf+0x440>
    800079ac:	00000097          	auipc	ra,0x0
    800079b0:	9e8080e7          	jalr	-1560(ra) # 80007394 <consputc>
    800079b4:	000c8493          	mv	s1,s9
    800079b8:	00094503          	lbu	a0,0(s2)
    800079bc:	c60510e3          	bnez	a0,8000761c <__printf+0xa4>
    800079c0:	e40c0ee3          	beqz	s8,8000781c <__printf+0x2a4>
    800079c4:	00005517          	auipc	a0,0x5
    800079c8:	71c50513          	addi	a0,a0,1820 # 8000d0e0 <pr>
    800079cc:	00001097          	auipc	ra,0x1
    800079d0:	94c080e7          	jalr	-1716(ra) # 80008318 <release>
    800079d4:	e49ff06f          	j	8000781c <__printf+0x2a4>
    800079d8:	f7843783          	ld	a5,-136(s0)
    800079dc:	03000513          	li	a0,48
    800079e0:	01000d13          	li	s10,16
    800079e4:	00878713          	addi	a4,a5,8
    800079e8:	0007bc83          	ld	s9,0(a5)
    800079ec:	f6e43c23          	sd	a4,-136(s0)
    800079f0:	00000097          	auipc	ra,0x0
    800079f4:	9a4080e7          	jalr	-1628(ra) # 80007394 <consputc>
    800079f8:	07800513          	li	a0,120
    800079fc:	00000097          	auipc	ra,0x0
    80007a00:	998080e7          	jalr	-1640(ra) # 80007394 <consputc>
    80007a04:	00002d97          	auipc	s11,0x2
    80007a08:	d04d8d93          	addi	s11,s11,-764 # 80009708 <digits>
    80007a0c:	03ccd793          	srli	a5,s9,0x3c
    80007a10:	00fd87b3          	add	a5,s11,a5
    80007a14:	0007c503          	lbu	a0,0(a5)
    80007a18:	fffd0d1b          	addiw	s10,s10,-1
    80007a1c:	004c9c93          	slli	s9,s9,0x4
    80007a20:	00000097          	auipc	ra,0x0
    80007a24:	974080e7          	jalr	-1676(ra) # 80007394 <consputc>
    80007a28:	fe0d12e3          	bnez	s10,80007a0c <__printf+0x494>
    80007a2c:	f8dff06f          	j	800079b8 <__printf+0x440>
    80007a30:	f7843783          	ld	a5,-136(s0)
    80007a34:	0007bc83          	ld	s9,0(a5)
    80007a38:	00878793          	addi	a5,a5,8
    80007a3c:	f6f43c23          	sd	a5,-136(s0)
    80007a40:	000c9a63          	bnez	s9,80007a54 <__printf+0x4dc>
    80007a44:	1080006f          	j	80007b4c <__printf+0x5d4>
    80007a48:	001c8c93          	addi	s9,s9,1
    80007a4c:	00000097          	auipc	ra,0x0
    80007a50:	948080e7          	jalr	-1720(ra) # 80007394 <consputc>
    80007a54:	000cc503          	lbu	a0,0(s9)
    80007a58:	fe0518e3          	bnez	a0,80007a48 <__printf+0x4d0>
    80007a5c:	f5dff06f          	j	800079b8 <__printf+0x440>
    80007a60:	02500513          	li	a0,37
    80007a64:	00000097          	auipc	ra,0x0
    80007a68:	930080e7          	jalr	-1744(ra) # 80007394 <consputc>
    80007a6c:	000c8513          	mv	a0,s9
    80007a70:	00000097          	auipc	ra,0x0
    80007a74:	924080e7          	jalr	-1756(ra) # 80007394 <consputc>
    80007a78:	f41ff06f          	j	800079b8 <__printf+0x440>
    80007a7c:	02500513          	li	a0,37
    80007a80:	00000097          	auipc	ra,0x0
    80007a84:	914080e7          	jalr	-1772(ra) # 80007394 <consputc>
    80007a88:	f31ff06f          	j	800079b8 <__printf+0x440>
    80007a8c:	00030513          	mv	a0,t1
    80007a90:	00000097          	auipc	ra,0x0
    80007a94:	7bc080e7          	jalr	1980(ra) # 8000824c <acquire>
    80007a98:	b4dff06f          	j	800075e4 <__printf+0x6c>
    80007a9c:	40c0053b          	negw	a0,a2
    80007aa0:	00a00713          	li	a4,10
    80007aa4:	02e576bb          	remuw	a3,a0,a4
    80007aa8:	00002d97          	auipc	s11,0x2
    80007aac:	c60d8d93          	addi	s11,s11,-928 # 80009708 <digits>
    80007ab0:	ff700593          	li	a1,-9
    80007ab4:	02069693          	slli	a3,a3,0x20
    80007ab8:	0206d693          	srli	a3,a3,0x20
    80007abc:	00dd86b3          	add	a3,s11,a3
    80007ac0:	0006c683          	lbu	a3,0(a3)
    80007ac4:	02e557bb          	divuw	a5,a0,a4
    80007ac8:	f8d40023          	sb	a3,-128(s0)
    80007acc:	10b65e63          	bge	a2,a1,80007be8 <__printf+0x670>
    80007ad0:	06300593          	li	a1,99
    80007ad4:	02e7f6bb          	remuw	a3,a5,a4
    80007ad8:	02069693          	slli	a3,a3,0x20
    80007adc:	0206d693          	srli	a3,a3,0x20
    80007ae0:	00dd86b3          	add	a3,s11,a3
    80007ae4:	0006c683          	lbu	a3,0(a3)
    80007ae8:	02e7d73b          	divuw	a4,a5,a4
    80007aec:	00200793          	li	a5,2
    80007af0:	f8d400a3          	sb	a3,-127(s0)
    80007af4:	bca5ece3          	bltu	a1,a0,800076cc <__printf+0x154>
    80007af8:	ce5ff06f          	j	800077dc <__printf+0x264>
    80007afc:	40e007bb          	negw	a5,a4
    80007b00:	00002d97          	auipc	s11,0x2
    80007b04:	c08d8d93          	addi	s11,s11,-1016 # 80009708 <digits>
    80007b08:	00f7f693          	andi	a3,a5,15
    80007b0c:	00dd86b3          	add	a3,s11,a3
    80007b10:	0006c583          	lbu	a1,0(a3)
    80007b14:	ff100613          	li	a2,-15
    80007b18:	0047d69b          	srliw	a3,a5,0x4
    80007b1c:	f8b40023          	sb	a1,-128(s0)
    80007b20:	0047d59b          	srliw	a1,a5,0x4
    80007b24:	0ac75e63          	bge	a4,a2,80007be0 <__printf+0x668>
    80007b28:	00f6f693          	andi	a3,a3,15
    80007b2c:	00dd86b3          	add	a3,s11,a3
    80007b30:	0006c603          	lbu	a2,0(a3)
    80007b34:	00f00693          	li	a3,15
    80007b38:	0087d79b          	srliw	a5,a5,0x8
    80007b3c:	f8c400a3          	sb	a2,-127(s0)
    80007b40:	d8b6e4e3          	bltu	a3,a1,800078c8 <__printf+0x350>
    80007b44:	00200793          	li	a5,2
    80007b48:	e2dff06f          	j	80007974 <__printf+0x3fc>
    80007b4c:	00002c97          	auipc	s9,0x2
    80007b50:	b9cc8c93          	addi	s9,s9,-1124 # 800096e8 <CONSOLE_STATUS+0x6d8>
    80007b54:	02800513          	li	a0,40
    80007b58:	ef1ff06f          	j	80007a48 <__printf+0x4d0>
    80007b5c:	00700793          	li	a5,7
    80007b60:	00600c93          	li	s9,6
    80007b64:	e0dff06f          	j	80007970 <__printf+0x3f8>
    80007b68:	00700793          	li	a5,7
    80007b6c:	00600c93          	li	s9,6
    80007b70:	c69ff06f          	j	800077d8 <__printf+0x260>
    80007b74:	00300793          	li	a5,3
    80007b78:	00200c93          	li	s9,2
    80007b7c:	c5dff06f          	j	800077d8 <__printf+0x260>
    80007b80:	00300793          	li	a5,3
    80007b84:	00200c93          	li	s9,2
    80007b88:	de9ff06f          	j	80007970 <__printf+0x3f8>
    80007b8c:	00400793          	li	a5,4
    80007b90:	00300c93          	li	s9,3
    80007b94:	dddff06f          	j	80007970 <__printf+0x3f8>
    80007b98:	00400793          	li	a5,4
    80007b9c:	00300c93          	li	s9,3
    80007ba0:	c39ff06f          	j	800077d8 <__printf+0x260>
    80007ba4:	00500793          	li	a5,5
    80007ba8:	00400c93          	li	s9,4
    80007bac:	c2dff06f          	j	800077d8 <__printf+0x260>
    80007bb0:	00500793          	li	a5,5
    80007bb4:	00400c93          	li	s9,4
    80007bb8:	db9ff06f          	j	80007970 <__printf+0x3f8>
    80007bbc:	00600793          	li	a5,6
    80007bc0:	00500c93          	li	s9,5
    80007bc4:	dadff06f          	j	80007970 <__printf+0x3f8>
    80007bc8:	00600793          	li	a5,6
    80007bcc:	00500c93          	li	s9,5
    80007bd0:	c09ff06f          	j	800077d8 <__printf+0x260>
    80007bd4:	00800793          	li	a5,8
    80007bd8:	00700c93          	li	s9,7
    80007bdc:	bfdff06f          	j	800077d8 <__printf+0x260>
    80007be0:	00100793          	li	a5,1
    80007be4:	d91ff06f          	j	80007974 <__printf+0x3fc>
    80007be8:	00100793          	li	a5,1
    80007bec:	bf1ff06f          	j	800077dc <__printf+0x264>
    80007bf0:	00900793          	li	a5,9
    80007bf4:	00800c93          	li	s9,8
    80007bf8:	be1ff06f          	j	800077d8 <__printf+0x260>
    80007bfc:	00002517          	auipc	a0,0x2
    80007c00:	af450513          	addi	a0,a0,-1292 # 800096f0 <CONSOLE_STATUS+0x6e0>
    80007c04:	00000097          	auipc	ra,0x0
    80007c08:	918080e7          	jalr	-1768(ra) # 8000751c <panic>

0000000080007c0c <printfinit>:
    80007c0c:	fe010113          	addi	sp,sp,-32
    80007c10:	00813823          	sd	s0,16(sp)
    80007c14:	00913423          	sd	s1,8(sp)
    80007c18:	00113c23          	sd	ra,24(sp)
    80007c1c:	02010413          	addi	s0,sp,32
    80007c20:	00005497          	auipc	s1,0x5
    80007c24:	4c048493          	addi	s1,s1,1216 # 8000d0e0 <pr>
    80007c28:	00048513          	mv	a0,s1
    80007c2c:	00002597          	auipc	a1,0x2
    80007c30:	ad458593          	addi	a1,a1,-1324 # 80009700 <CONSOLE_STATUS+0x6f0>
    80007c34:	00000097          	auipc	ra,0x0
    80007c38:	5f4080e7          	jalr	1524(ra) # 80008228 <initlock>
    80007c3c:	01813083          	ld	ra,24(sp)
    80007c40:	01013403          	ld	s0,16(sp)
    80007c44:	0004ac23          	sw	zero,24(s1)
    80007c48:	00813483          	ld	s1,8(sp)
    80007c4c:	02010113          	addi	sp,sp,32
    80007c50:	00008067          	ret

0000000080007c54 <uartinit>:
    80007c54:	ff010113          	addi	sp,sp,-16
    80007c58:	00813423          	sd	s0,8(sp)
    80007c5c:	01010413          	addi	s0,sp,16
    80007c60:	100007b7          	lui	a5,0x10000
    80007c64:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>
    80007c68:	f8000713          	li	a4,-128
    80007c6c:	00e781a3          	sb	a4,3(a5)
    80007c70:	00300713          	li	a4,3
    80007c74:	00e78023          	sb	a4,0(a5)
    80007c78:	000780a3          	sb	zero,1(a5)
    80007c7c:	00e781a3          	sb	a4,3(a5)
    80007c80:	00700693          	li	a3,7
    80007c84:	00d78123          	sb	a3,2(a5)
    80007c88:	00e780a3          	sb	a4,1(a5)
    80007c8c:	00813403          	ld	s0,8(sp)
    80007c90:	01010113          	addi	sp,sp,16
    80007c94:	00008067          	ret

0000000080007c98 <uartputc>:
    80007c98:	00004797          	auipc	a5,0x4
    80007c9c:	ef07a783          	lw	a5,-272(a5) # 8000bb88 <panicked>
    80007ca0:	00078463          	beqz	a5,80007ca8 <uartputc+0x10>
    80007ca4:	0000006f          	j	80007ca4 <uartputc+0xc>
    80007ca8:	fd010113          	addi	sp,sp,-48
    80007cac:	02813023          	sd	s0,32(sp)
    80007cb0:	00913c23          	sd	s1,24(sp)
    80007cb4:	01213823          	sd	s2,16(sp)
    80007cb8:	01313423          	sd	s3,8(sp)
    80007cbc:	02113423          	sd	ra,40(sp)
    80007cc0:	03010413          	addi	s0,sp,48
    80007cc4:	00004917          	auipc	s2,0x4
    80007cc8:	ecc90913          	addi	s2,s2,-308 # 8000bb90 <uart_tx_r>
    80007ccc:	00093783          	ld	a5,0(s2)
    80007cd0:	00004497          	auipc	s1,0x4
    80007cd4:	ec848493          	addi	s1,s1,-312 # 8000bb98 <uart_tx_w>
    80007cd8:	0004b703          	ld	a4,0(s1)
    80007cdc:	02078693          	addi	a3,a5,32
    80007ce0:	00050993          	mv	s3,a0
    80007ce4:	02e69c63          	bne	a3,a4,80007d1c <uartputc+0x84>
    80007ce8:	00001097          	auipc	ra,0x1
    80007cec:	834080e7          	jalr	-1996(ra) # 8000851c <push_on>
    80007cf0:	00093783          	ld	a5,0(s2)
    80007cf4:	0004b703          	ld	a4,0(s1)
    80007cf8:	02078793          	addi	a5,a5,32
    80007cfc:	00e79463          	bne	a5,a4,80007d04 <uartputc+0x6c>
    80007d00:	0000006f          	j	80007d00 <uartputc+0x68>
    80007d04:	00001097          	auipc	ra,0x1
    80007d08:	88c080e7          	jalr	-1908(ra) # 80008590 <pop_on>
    80007d0c:	00093783          	ld	a5,0(s2)
    80007d10:	0004b703          	ld	a4,0(s1)
    80007d14:	02078693          	addi	a3,a5,32
    80007d18:	fce688e3          	beq	a3,a4,80007ce8 <uartputc+0x50>
    80007d1c:	01f77693          	andi	a3,a4,31
    80007d20:	00005597          	auipc	a1,0x5
    80007d24:	3e058593          	addi	a1,a1,992 # 8000d100 <uart_tx_buf>
    80007d28:	00d586b3          	add	a3,a1,a3
    80007d2c:	00170713          	addi	a4,a4,1
    80007d30:	01368023          	sb	s3,0(a3)
    80007d34:	00e4b023          	sd	a4,0(s1)
    80007d38:	10000637          	lui	a2,0x10000
    80007d3c:	02f71063          	bne	a4,a5,80007d5c <uartputc+0xc4>
    80007d40:	0340006f          	j	80007d74 <uartputc+0xdc>
    80007d44:	00074703          	lbu	a4,0(a4)
    80007d48:	00f93023          	sd	a5,0(s2)
    80007d4c:	00e60023          	sb	a4,0(a2) # 10000000 <_entry-0x70000000>
    80007d50:	00093783          	ld	a5,0(s2)
    80007d54:	0004b703          	ld	a4,0(s1)
    80007d58:	00f70e63          	beq	a4,a5,80007d74 <uartputc+0xdc>
    80007d5c:	00564683          	lbu	a3,5(a2)
    80007d60:	01f7f713          	andi	a4,a5,31
    80007d64:	00e58733          	add	a4,a1,a4
    80007d68:	0206f693          	andi	a3,a3,32
    80007d6c:	00178793          	addi	a5,a5,1
    80007d70:	fc069ae3          	bnez	a3,80007d44 <uartputc+0xac>
    80007d74:	02813083          	ld	ra,40(sp)
    80007d78:	02013403          	ld	s0,32(sp)
    80007d7c:	01813483          	ld	s1,24(sp)
    80007d80:	01013903          	ld	s2,16(sp)
    80007d84:	00813983          	ld	s3,8(sp)
    80007d88:	03010113          	addi	sp,sp,48
    80007d8c:	00008067          	ret

0000000080007d90 <uartputc_sync>:
    80007d90:	ff010113          	addi	sp,sp,-16
    80007d94:	00813423          	sd	s0,8(sp)
    80007d98:	01010413          	addi	s0,sp,16
    80007d9c:	00004717          	auipc	a4,0x4
    80007da0:	dec72703          	lw	a4,-532(a4) # 8000bb88 <panicked>
    80007da4:	02071663          	bnez	a4,80007dd0 <uartputc_sync+0x40>
    80007da8:	00050793          	mv	a5,a0
    80007dac:	100006b7          	lui	a3,0x10000
    80007db0:	0056c703          	lbu	a4,5(a3) # 10000005 <_entry-0x6ffffffb>
    80007db4:	02077713          	andi	a4,a4,32
    80007db8:	fe070ce3          	beqz	a4,80007db0 <uartputc_sync+0x20>
    80007dbc:	0ff7f793          	andi	a5,a5,255
    80007dc0:	00f68023          	sb	a5,0(a3)
    80007dc4:	00813403          	ld	s0,8(sp)
    80007dc8:	01010113          	addi	sp,sp,16
    80007dcc:	00008067          	ret
    80007dd0:	0000006f          	j	80007dd0 <uartputc_sync+0x40>

0000000080007dd4 <uartstart>:
    80007dd4:	ff010113          	addi	sp,sp,-16
    80007dd8:	00813423          	sd	s0,8(sp)
    80007ddc:	01010413          	addi	s0,sp,16
    80007de0:	00004617          	auipc	a2,0x4
    80007de4:	db060613          	addi	a2,a2,-592 # 8000bb90 <uart_tx_r>
    80007de8:	00004517          	auipc	a0,0x4
    80007dec:	db050513          	addi	a0,a0,-592 # 8000bb98 <uart_tx_w>
    80007df0:	00063783          	ld	a5,0(a2)
    80007df4:	00053703          	ld	a4,0(a0)
    80007df8:	04f70263          	beq	a4,a5,80007e3c <uartstart+0x68>
    80007dfc:	100005b7          	lui	a1,0x10000
    80007e00:	00005817          	auipc	a6,0x5
    80007e04:	30080813          	addi	a6,a6,768 # 8000d100 <uart_tx_buf>
    80007e08:	01c0006f          	j	80007e24 <uartstart+0x50>
    80007e0c:	0006c703          	lbu	a4,0(a3)
    80007e10:	00f63023          	sd	a5,0(a2)
    80007e14:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80007e18:	00063783          	ld	a5,0(a2)
    80007e1c:	00053703          	ld	a4,0(a0)
    80007e20:	00f70e63          	beq	a4,a5,80007e3c <uartstart+0x68>
    80007e24:	01f7f713          	andi	a4,a5,31
    80007e28:	00e806b3          	add	a3,a6,a4
    80007e2c:	0055c703          	lbu	a4,5(a1)
    80007e30:	00178793          	addi	a5,a5,1
    80007e34:	02077713          	andi	a4,a4,32
    80007e38:	fc071ae3          	bnez	a4,80007e0c <uartstart+0x38>
    80007e3c:	00813403          	ld	s0,8(sp)
    80007e40:	01010113          	addi	sp,sp,16
    80007e44:	00008067          	ret

0000000080007e48 <uartgetc>:
    80007e48:	ff010113          	addi	sp,sp,-16
    80007e4c:	00813423          	sd	s0,8(sp)
    80007e50:	01010413          	addi	s0,sp,16
    80007e54:	10000737          	lui	a4,0x10000
    80007e58:	00574783          	lbu	a5,5(a4) # 10000005 <_entry-0x6ffffffb>
    80007e5c:	0017f793          	andi	a5,a5,1
    80007e60:	00078c63          	beqz	a5,80007e78 <uartgetc+0x30>
    80007e64:	00074503          	lbu	a0,0(a4)
    80007e68:	0ff57513          	andi	a0,a0,255
    80007e6c:	00813403          	ld	s0,8(sp)
    80007e70:	01010113          	addi	sp,sp,16
    80007e74:	00008067          	ret
    80007e78:	fff00513          	li	a0,-1
    80007e7c:	ff1ff06f          	j	80007e6c <uartgetc+0x24>

0000000080007e80 <uartintr>:
    80007e80:	100007b7          	lui	a5,0x10000
    80007e84:	0057c783          	lbu	a5,5(a5) # 10000005 <_entry-0x6ffffffb>
    80007e88:	0017f793          	andi	a5,a5,1
    80007e8c:	0a078463          	beqz	a5,80007f34 <uartintr+0xb4>
    80007e90:	fe010113          	addi	sp,sp,-32
    80007e94:	00813823          	sd	s0,16(sp)
    80007e98:	00913423          	sd	s1,8(sp)
    80007e9c:	00113c23          	sd	ra,24(sp)
    80007ea0:	02010413          	addi	s0,sp,32
    80007ea4:	100004b7          	lui	s1,0x10000
    80007ea8:	0004c503          	lbu	a0,0(s1) # 10000000 <_entry-0x70000000>
    80007eac:	0ff57513          	andi	a0,a0,255
    80007eb0:	fffff097          	auipc	ra,0xfffff
    80007eb4:	534080e7          	jalr	1332(ra) # 800073e4 <consoleintr>
    80007eb8:	0054c783          	lbu	a5,5(s1)
    80007ebc:	0017f793          	andi	a5,a5,1
    80007ec0:	fe0794e3          	bnez	a5,80007ea8 <uartintr+0x28>
    80007ec4:	00004617          	auipc	a2,0x4
    80007ec8:	ccc60613          	addi	a2,a2,-820 # 8000bb90 <uart_tx_r>
    80007ecc:	00004517          	auipc	a0,0x4
    80007ed0:	ccc50513          	addi	a0,a0,-820 # 8000bb98 <uart_tx_w>
    80007ed4:	00063783          	ld	a5,0(a2)
    80007ed8:	00053703          	ld	a4,0(a0)
    80007edc:	04f70263          	beq	a4,a5,80007f20 <uartintr+0xa0>
    80007ee0:	100005b7          	lui	a1,0x10000
    80007ee4:	00005817          	auipc	a6,0x5
    80007ee8:	21c80813          	addi	a6,a6,540 # 8000d100 <uart_tx_buf>
    80007eec:	01c0006f          	j	80007f08 <uartintr+0x88>
    80007ef0:	0006c703          	lbu	a4,0(a3)
    80007ef4:	00f63023          	sd	a5,0(a2)
    80007ef8:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80007efc:	00063783          	ld	a5,0(a2)
    80007f00:	00053703          	ld	a4,0(a0)
    80007f04:	00f70e63          	beq	a4,a5,80007f20 <uartintr+0xa0>
    80007f08:	01f7f713          	andi	a4,a5,31
    80007f0c:	00e806b3          	add	a3,a6,a4
    80007f10:	0055c703          	lbu	a4,5(a1)
    80007f14:	00178793          	addi	a5,a5,1
    80007f18:	02077713          	andi	a4,a4,32
    80007f1c:	fc071ae3          	bnez	a4,80007ef0 <uartintr+0x70>
    80007f20:	01813083          	ld	ra,24(sp)
    80007f24:	01013403          	ld	s0,16(sp)
    80007f28:	00813483          	ld	s1,8(sp)
    80007f2c:	02010113          	addi	sp,sp,32
    80007f30:	00008067          	ret
    80007f34:	00004617          	auipc	a2,0x4
    80007f38:	c5c60613          	addi	a2,a2,-932 # 8000bb90 <uart_tx_r>
    80007f3c:	00004517          	auipc	a0,0x4
    80007f40:	c5c50513          	addi	a0,a0,-932 # 8000bb98 <uart_tx_w>
    80007f44:	00063783          	ld	a5,0(a2)
    80007f48:	00053703          	ld	a4,0(a0)
    80007f4c:	04f70263          	beq	a4,a5,80007f90 <uartintr+0x110>
    80007f50:	100005b7          	lui	a1,0x10000
    80007f54:	00005817          	auipc	a6,0x5
    80007f58:	1ac80813          	addi	a6,a6,428 # 8000d100 <uart_tx_buf>
    80007f5c:	01c0006f          	j	80007f78 <uartintr+0xf8>
    80007f60:	0006c703          	lbu	a4,0(a3)
    80007f64:	00f63023          	sd	a5,0(a2)
    80007f68:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80007f6c:	00063783          	ld	a5,0(a2)
    80007f70:	00053703          	ld	a4,0(a0)
    80007f74:	02f70063          	beq	a4,a5,80007f94 <uartintr+0x114>
    80007f78:	01f7f713          	andi	a4,a5,31
    80007f7c:	00e806b3          	add	a3,a6,a4
    80007f80:	0055c703          	lbu	a4,5(a1)
    80007f84:	00178793          	addi	a5,a5,1
    80007f88:	02077713          	andi	a4,a4,32
    80007f8c:	fc071ae3          	bnez	a4,80007f60 <uartintr+0xe0>
    80007f90:	00008067          	ret
    80007f94:	00008067          	ret

0000000080007f98 <kinit>:
    80007f98:	fc010113          	addi	sp,sp,-64
    80007f9c:	02913423          	sd	s1,40(sp)
    80007fa0:	fffff7b7          	lui	a5,0xfffff
    80007fa4:	00006497          	auipc	s1,0x6
    80007fa8:	17b48493          	addi	s1,s1,379 # 8000e11f <end+0xfff>
    80007fac:	02813823          	sd	s0,48(sp)
    80007fb0:	01313c23          	sd	s3,24(sp)
    80007fb4:	00f4f4b3          	and	s1,s1,a5
    80007fb8:	02113c23          	sd	ra,56(sp)
    80007fbc:	03213023          	sd	s2,32(sp)
    80007fc0:	01413823          	sd	s4,16(sp)
    80007fc4:	01513423          	sd	s5,8(sp)
    80007fc8:	04010413          	addi	s0,sp,64
    80007fcc:	000017b7          	lui	a5,0x1
    80007fd0:	01100993          	li	s3,17
    80007fd4:	00f487b3          	add	a5,s1,a5
    80007fd8:	01b99993          	slli	s3,s3,0x1b
    80007fdc:	06f9e063          	bltu	s3,a5,8000803c <kinit+0xa4>
    80007fe0:	00005a97          	auipc	s5,0x5
    80007fe4:	140a8a93          	addi	s5,s5,320 # 8000d120 <end>
    80007fe8:	0754ec63          	bltu	s1,s5,80008060 <kinit+0xc8>
    80007fec:	0734fa63          	bgeu	s1,s3,80008060 <kinit+0xc8>
    80007ff0:	00088a37          	lui	s4,0x88
    80007ff4:	fffa0a13          	addi	s4,s4,-1 # 87fff <_entry-0x7ff78001>
    80007ff8:	00004917          	auipc	s2,0x4
    80007ffc:	ba890913          	addi	s2,s2,-1112 # 8000bba0 <kmem>
    80008000:	00ca1a13          	slli	s4,s4,0xc
    80008004:	0140006f          	j	80008018 <kinit+0x80>
    80008008:	000017b7          	lui	a5,0x1
    8000800c:	00f484b3          	add	s1,s1,a5
    80008010:	0554e863          	bltu	s1,s5,80008060 <kinit+0xc8>
    80008014:	0534f663          	bgeu	s1,s3,80008060 <kinit+0xc8>
    80008018:	00001637          	lui	a2,0x1
    8000801c:	00100593          	li	a1,1
    80008020:	00048513          	mv	a0,s1
    80008024:	00000097          	auipc	ra,0x0
    80008028:	5e4080e7          	jalr	1508(ra) # 80008608 <__memset>
    8000802c:	00093783          	ld	a5,0(s2)
    80008030:	00f4b023          	sd	a5,0(s1)
    80008034:	00993023          	sd	s1,0(s2)
    80008038:	fd4498e3          	bne	s1,s4,80008008 <kinit+0x70>
    8000803c:	03813083          	ld	ra,56(sp)
    80008040:	03013403          	ld	s0,48(sp)
    80008044:	02813483          	ld	s1,40(sp)
    80008048:	02013903          	ld	s2,32(sp)
    8000804c:	01813983          	ld	s3,24(sp)
    80008050:	01013a03          	ld	s4,16(sp)
    80008054:	00813a83          	ld	s5,8(sp)
    80008058:	04010113          	addi	sp,sp,64
    8000805c:	00008067          	ret
    80008060:	00001517          	auipc	a0,0x1
    80008064:	6c050513          	addi	a0,a0,1728 # 80009720 <digits+0x18>
    80008068:	fffff097          	auipc	ra,0xfffff
    8000806c:	4b4080e7          	jalr	1204(ra) # 8000751c <panic>

0000000080008070 <freerange>:
    80008070:	fc010113          	addi	sp,sp,-64
    80008074:	000017b7          	lui	a5,0x1
    80008078:	02913423          	sd	s1,40(sp)
    8000807c:	fff78493          	addi	s1,a5,-1 # fff <_entry-0x7ffff001>
    80008080:	009504b3          	add	s1,a0,s1
    80008084:	fffff537          	lui	a0,0xfffff
    80008088:	02813823          	sd	s0,48(sp)
    8000808c:	02113c23          	sd	ra,56(sp)
    80008090:	03213023          	sd	s2,32(sp)
    80008094:	01313c23          	sd	s3,24(sp)
    80008098:	01413823          	sd	s4,16(sp)
    8000809c:	01513423          	sd	s5,8(sp)
    800080a0:	01613023          	sd	s6,0(sp)
    800080a4:	04010413          	addi	s0,sp,64
    800080a8:	00a4f4b3          	and	s1,s1,a0
    800080ac:	00f487b3          	add	a5,s1,a5
    800080b0:	06f5e463          	bltu	a1,a5,80008118 <freerange+0xa8>
    800080b4:	00005a97          	auipc	s5,0x5
    800080b8:	06ca8a93          	addi	s5,s5,108 # 8000d120 <end>
    800080bc:	0954e263          	bltu	s1,s5,80008140 <freerange+0xd0>
    800080c0:	01100993          	li	s3,17
    800080c4:	01b99993          	slli	s3,s3,0x1b
    800080c8:	0734fc63          	bgeu	s1,s3,80008140 <freerange+0xd0>
    800080cc:	00058a13          	mv	s4,a1
    800080d0:	00004917          	auipc	s2,0x4
    800080d4:	ad090913          	addi	s2,s2,-1328 # 8000bba0 <kmem>
    800080d8:	00002b37          	lui	s6,0x2
    800080dc:	0140006f          	j	800080f0 <freerange+0x80>
    800080e0:	000017b7          	lui	a5,0x1
    800080e4:	00f484b3          	add	s1,s1,a5
    800080e8:	0554ec63          	bltu	s1,s5,80008140 <freerange+0xd0>
    800080ec:	0534fa63          	bgeu	s1,s3,80008140 <freerange+0xd0>
    800080f0:	00001637          	lui	a2,0x1
    800080f4:	00100593          	li	a1,1
    800080f8:	00048513          	mv	a0,s1
    800080fc:	00000097          	auipc	ra,0x0
    80008100:	50c080e7          	jalr	1292(ra) # 80008608 <__memset>
    80008104:	00093703          	ld	a4,0(s2)
    80008108:	016487b3          	add	a5,s1,s6
    8000810c:	00e4b023          	sd	a4,0(s1)
    80008110:	00993023          	sd	s1,0(s2)
    80008114:	fcfa76e3          	bgeu	s4,a5,800080e0 <freerange+0x70>
    80008118:	03813083          	ld	ra,56(sp)
    8000811c:	03013403          	ld	s0,48(sp)
    80008120:	02813483          	ld	s1,40(sp)
    80008124:	02013903          	ld	s2,32(sp)
    80008128:	01813983          	ld	s3,24(sp)
    8000812c:	01013a03          	ld	s4,16(sp)
    80008130:	00813a83          	ld	s5,8(sp)
    80008134:	00013b03          	ld	s6,0(sp)
    80008138:	04010113          	addi	sp,sp,64
    8000813c:	00008067          	ret
    80008140:	00001517          	auipc	a0,0x1
    80008144:	5e050513          	addi	a0,a0,1504 # 80009720 <digits+0x18>
    80008148:	fffff097          	auipc	ra,0xfffff
    8000814c:	3d4080e7          	jalr	980(ra) # 8000751c <panic>

0000000080008150 <kfree>:
    80008150:	fe010113          	addi	sp,sp,-32
    80008154:	00813823          	sd	s0,16(sp)
    80008158:	00113c23          	sd	ra,24(sp)
    8000815c:	00913423          	sd	s1,8(sp)
    80008160:	02010413          	addi	s0,sp,32
    80008164:	03451793          	slli	a5,a0,0x34
    80008168:	04079c63          	bnez	a5,800081c0 <kfree+0x70>
    8000816c:	00005797          	auipc	a5,0x5
    80008170:	fb478793          	addi	a5,a5,-76 # 8000d120 <end>
    80008174:	00050493          	mv	s1,a0
    80008178:	04f56463          	bltu	a0,a5,800081c0 <kfree+0x70>
    8000817c:	01100793          	li	a5,17
    80008180:	01b79793          	slli	a5,a5,0x1b
    80008184:	02f57e63          	bgeu	a0,a5,800081c0 <kfree+0x70>
    80008188:	00001637          	lui	a2,0x1
    8000818c:	00100593          	li	a1,1
    80008190:	00000097          	auipc	ra,0x0
    80008194:	478080e7          	jalr	1144(ra) # 80008608 <__memset>
    80008198:	00004797          	auipc	a5,0x4
    8000819c:	a0878793          	addi	a5,a5,-1528 # 8000bba0 <kmem>
    800081a0:	0007b703          	ld	a4,0(a5)
    800081a4:	01813083          	ld	ra,24(sp)
    800081a8:	01013403          	ld	s0,16(sp)
    800081ac:	00e4b023          	sd	a4,0(s1)
    800081b0:	0097b023          	sd	s1,0(a5)
    800081b4:	00813483          	ld	s1,8(sp)
    800081b8:	02010113          	addi	sp,sp,32
    800081bc:	00008067          	ret
    800081c0:	00001517          	auipc	a0,0x1
    800081c4:	56050513          	addi	a0,a0,1376 # 80009720 <digits+0x18>
    800081c8:	fffff097          	auipc	ra,0xfffff
    800081cc:	354080e7          	jalr	852(ra) # 8000751c <panic>

00000000800081d0 <kalloc>:
    800081d0:	fe010113          	addi	sp,sp,-32
    800081d4:	00813823          	sd	s0,16(sp)
    800081d8:	00913423          	sd	s1,8(sp)
    800081dc:	00113c23          	sd	ra,24(sp)
    800081e0:	02010413          	addi	s0,sp,32
    800081e4:	00004797          	auipc	a5,0x4
    800081e8:	9bc78793          	addi	a5,a5,-1604 # 8000bba0 <kmem>
    800081ec:	0007b483          	ld	s1,0(a5)
    800081f0:	02048063          	beqz	s1,80008210 <kalloc+0x40>
    800081f4:	0004b703          	ld	a4,0(s1)
    800081f8:	00001637          	lui	a2,0x1
    800081fc:	00500593          	li	a1,5
    80008200:	00048513          	mv	a0,s1
    80008204:	00e7b023          	sd	a4,0(a5)
    80008208:	00000097          	auipc	ra,0x0
    8000820c:	400080e7          	jalr	1024(ra) # 80008608 <__memset>
    80008210:	01813083          	ld	ra,24(sp)
    80008214:	01013403          	ld	s0,16(sp)
    80008218:	00048513          	mv	a0,s1
    8000821c:	00813483          	ld	s1,8(sp)
    80008220:	02010113          	addi	sp,sp,32
    80008224:	00008067          	ret

0000000080008228 <initlock>:
    80008228:	ff010113          	addi	sp,sp,-16
    8000822c:	00813423          	sd	s0,8(sp)
    80008230:	01010413          	addi	s0,sp,16
    80008234:	00813403          	ld	s0,8(sp)
    80008238:	00b53423          	sd	a1,8(a0)
    8000823c:	00052023          	sw	zero,0(a0)
    80008240:	00053823          	sd	zero,16(a0)
    80008244:	01010113          	addi	sp,sp,16
    80008248:	00008067          	ret

000000008000824c <acquire>:
    8000824c:	fe010113          	addi	sp,sp,-32
    80008250:	00813823          	sd	s0,16(sp)
    80008254:	00913423          	sd	s1,8(sp)
    80008258:	00113c23          	sd	ra,24(sp)
    8000825c:	01213023          	sd	s2,0(sp)
    80008260:	02010413          	addi	s0,sp,32
    80008264:	00050493          	mv	s1,a0
    80008268:	10002973          	csrr	s2,sstatus
    8000826c:	100027f3          	csrr	a5,sstatus
    80008270:	ffd7f793          	andi	a5,a5,-3
    80008274:	10079073          	csrw	sstatus,a5
    80008278:	fffff097          	auipc	ra,0xfffff
    8000827c:	8e0080e7          	jalr	-1824(ra) # 80006b58 <mycpu>
    80008280:	07852783          	lw	a5,120(a0)
    80008284:	06078e63          	beqz	a5,80008300 <acquire+0xb4>
    80008288:	fffff097          	auipc	ra,0xfffff
    8000828c:	8d0080e7          	jalr	-1840(ra) # 80006b58 <mycpu>
    80008290:	07852783          	lw	a5,120(a0)
    80008294:	0004a703          	lw	a4,0(s1)
    80008298:	0017879b          	addiw	a5,a5,1
    8000829c:	06f52c23          	sw	a5,120(a0)
    800082a0:	04071063          	bnez	a4,800082e0 <acquire+0x94>
    800082a4:	00100713          	li	a4,1
    800082a8:	00070793          	mv	a5,a4
    800082ac:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    800082b0:	0007879b          	sext.w	a5,a5
    800082b4:	fe079ae3          	bnez	a5,800082a8 <acquire+0x5c>
    800082b8:	0ff0000f          	fence
    800082bc:	fffff097          	auipc	ra,0xfffff
    800082c0:	89c080e7          	jalr	-1892(ra) # 80006b58 <mycpu>
    800082c4:	01813083          	ld	ra,24(sp)
    800082c8:	01013403          	ld	s0,16(sp)
    800082cc:	00a4b823          	sd	a0,16(s1)
    800082d0:	00013903          	ld	s2,0(sp)
    800082d4:	00813483          	ld	s1,8(sp)
    800082d8:	02010113          	addi	sp,sp,32
    800082dc:	00008067          	ret
    800082e0:	0104b903          	ld	s2,16(s1)
    800082e4:	fffff097          	auipc	ra,0xfffff
    800082e8:	874080e7          	jalr	-1932(ra) # 80006b58 <mycpu>
    800082ec:	faa91ce3          	bne	s2,a0,800082a4 <acquire+0x58>
    800082f0:	00001517          	auipc	a0,0x1
    800082f4:	43850513          	addi	a0,a0,1080 # 80009728 <digits+0x20>
    800082f8:	fffff097          	auipc	ra,0xfffff
    800082fc:	224080e7          	jalr	548(ra) # 8000751c <panic>
    80008300:	00195913          	srli	s2,s2,0x1
    80008304:	fffff097          	auipc	ra,0xfffff
    80008308:	854080e7          	jalr	-1964(ra) # 80006b58 <mycpu>
    8000830c:	00197913          	andi	s2,s2,1
    80008310:	07252e23          	sw	s2,124(a0)
    80008314:	f75ff06f          	j	80008288 <acquire+0x3c>

0000000080008318 <release>:
    80008318:	fe010113          	addi	sp,sp,-32
    8000831c:	00813823          	sd	s0,16(sp)
    80008320:	00113c23          	sd	ra,24(sp)
    80008324:	00913423          	sd	s1,8(sp)
    80008328:	01213023          	sd	s2,0(sp)
    8000832c:	02010413          	addi	s0,sp,32
    80008330:	00052783          	lw	a5,0(a0)
    80008334:	00079a63          	bnez	a5,80008348 <release+0x30>
    80008338:	00001517          	auipc	a0,0x1
    8000833c:	3f850513          	addi	a0,a0,1016 # 80009730 <digits+0x28>
    80008340:	fffff097          	auipc	ra,0xfffff
    80008344:	1dc080e7          	jalr	476(ra) # 8000751c <panic>
    80008348:	01053903          	ld	s2,16(a0)
    8000834c:	00050493          	mv	s1,a0
    80008350:	fffff097          	auipc	ra,0xfffff
    80008354:	808080e7          	jalr	-2040(ra) # 80006b58 <mycpu>
    80008358:	fea910e3          	bne	s2,a0,80008338 <release+0x20>
    8000835c:	0004b823          	sd	zero,16(s1)
    80008360:	0ff0000f          	fence
    80008364:	0f50000f          	fence	iorw,ow
    80008368:	0804a02f          	amoswap.w	zero,zero,(s1)
    8000836c:	ffffe097          	auipc	ra,0xffffe
    80008370:	7ec080e7          	jalr	2028(ra) # 80006b58 <mycpu>
    80008374:	100027f3          	csrr	a5,sstatus
    80008378:	0027f793          	andi	a5,a5,2
    8000837c:	04079a63          	bnez	a5,800083d0 <release+0xb8>
    80008380:	07852783          	lw	a5,120(a0)
    80008384:	02f05e63          	blez	a5,800083c0 <release+0xa8>
    80008388:	fff7871b          	addiw	a4,a5,-1
    8000838c:	06e52c23          	sw	a4,120(a0)
    80008390:	00071c63          	bnez	a4,800083a8 <release+0x90>
    80008394:	07c52783          	lw	a5,124(a0)
    80008398:	00078863          	beqz	a5,800083a8 <release+0x90>
    8000839c:	100027f3          	csrr	a5,sstatus
    800083a0:	0027e793          	ori	a5,a5,2
    800083a4:	10079073          	csrw	sstatus,a5
    800083a8:	01813083          	ld	ra,24(sp)
    800083ac:	01013403          	ld	s0,16(sp)
    800083b0:	00813483          	ld	s1,8(sp)
    800083b4:	00013903          	ld	s2,0(sp)
    800083b8:	02010113          	addi	sp,sp,32
    800083bc:	00008067          	ret
    800083c0:	00001517          	auipc	a0,0x1
    800083c4:	39050513          	addi	a0,a0,912 # 80009750 <digits+0x48>
    800083c8:	fffff097          	auipc	ra,0xfffff
    800083cc:	154080e7          	jalr	340(ra) # 8000751c <panic>
    800083d0:	00001517          	auipc	a0,0x1
    800083d4:	36850513          	addi	a0,a0,872 # 80009738 <digits+0x30>
    800083d8:	fffff097          	auipc	ra,0xfffff
    800083dc:	144080e7          	jalr	324(ra) # 8000751c <panic>

00000000800083e0 <holding>:
    800083e0:	00052783          	lw	a5,0(a0)
    800083e4:	00079663          	bnez	a5,800083f0 <holding+0x10>
    800083e8:	00000513          	li	a0,0
    800083ec:	00008067          	ret
    800083f0:	fe010113          	addi	sp,sp,-32
    800083f4:	00813823          	sd	s0,16(sp)
    800083f8:	00913423          	sd	s1,8(sp)
    800083fc:	00113c23          	sd	ra,24(sp)
    80008400:	02010413          	addi	s0,sp,32
    80008404:	01053483          	ld	s1,16(a0)
    80008408:	ffffe097          	auipc	ra,0xffffe
    8000840c:	750080e7          	jalr	1872(ra) # 80006b58 <mycpu>
    80008410:	01813083          	ld	ra,24(sp)
    80008414:	01013403          	ld	s0,16(sp)
    80008418:	40a48533          	sub	a0,s1,a0
    8000841c:	00153513          	seqz	a0,a0
    80008420:	00813483          	ld	s1,8(sp)
    80008424:	02010113          	addi	sp,sp,32
    80008428:	00008067          	ret

000000008000842c <push_off>:
    8000842c:	fe010113          	addi	sp,sp,-32
    80008430:	00813823          	sd	s0,16(sp)
    80008434:	00113c23          	sd	ra,24(sp)
    80008438:	00913423          	sd	s1,8(sp)
    8000843c:	02010413          	addi	s0,sp,32
    80008440:	100024f3          	csrr	s1,sstatus
    80008444:	100027f3          	csrr	a5,sstatus
    80008448:	ffd7f793          	andi	a5,a5,-3
    8000844c:	10079073          	csrw	sstatus,a5
    80008450:	ffffe097          	auipc	ra,0xffffe
    80008454:	708080e7          	jalr	1800(ra) # 80006b58 <mycpu>
    80008458:	07852783          	lw	a5,120(a0)
    8000845c:	02078663          	beqz	a5,80008488 <push_off+0x5c>
    80008460:	ffffe097          	auipc	ra,0xffffe
    80008464:	6f8080e7          	jalr	1784(ra) # 80006b58 <mycpu>
    80008468:	07852783          	lw	a5,120(a0)
    8000846c:	01813083          	ld	ra,24(sp)
    80008470:	01013403          	ld	s0,16(sp)
    80008474:	0017879b          	addiw	a5,a5,1
    80008478:	06f52c23          	sw	a5,120(a0)
    8000847c:	00813483          	ld	s1,8(sp)
    80008480:	02010113          	addi	sp,sp,32
    80008484:	00008067          	ret
    80008488:	0014d493          	srli	s1,s1,0x1
    8000848c:	ffffe097          	auipc	ra,0xffffe
    80008490:	6cc080e7          	jalr	1740(ra) # 80006b58 <mycpu>
    80008494:	0014f493          	andi	s1,s1,1
    80008498:	06952e23          	sw	s1,124(a0)
    8000849c:	fc5ff06f          	j	80008460 <push_off+0x34>

00000000800084a0 <pop_off>:
    800084a0:	ff010113          	addi	sp,sp,-16
    800084a4:	00813023          	sd	s0,0(sp)
    800084a8:	00113423          	sd	ra,8(sp)
    800084ac:	01010413          	addi	s0,sp,16
    800084b0:	ffffe097          	auipc	ra,0xffffe
    800084b4:	6a8080e7          	jalr	1704(ra) # 80006b58 <mycpu>
    800084b8:	100027f3          	csrr	a5,sstatus
    800084bc:	0027f793          	andi	a5,a5,2
    800084c0:	04079663          	bnez	a5,8000850c <pop_off+0x6c>
    800084c4:	07852783          	lw	a5,120(a0)
    800084c8:	02f05a63          	blez	a5,800084fc <pop_off+0x5c>
    800084cc:	fff7871b          	addiw	a4,a5,-1
    800084d0:	06e52c23          	sw	a4,120(a0)
    800084d4:	00071c63          	bnez	a4,800084ec <pop_off+0x4c>
    800084d8:	07c52783          	lw	a5,124(a0)
    800084dc:	00078863          	beqz	a5,800084ec <pop_off+0x4c>
    800084e0:	100027f3          	csrr	a5,sstatus
    800084e4:	0027e793          	ori	a5,a5,2
    800084e8:	10079073          	csrw	sstatus,a5
    800084ec:	00813083          	ld	ra,8(sp)
    800084f0:	00013403          	ld	s0,0(sp)
    800084f4:	01010113          	addi	sp,sp,16
    800084f8:	00008067          	ret
    800084fc:	00001517          	auipc	a0,0x1
    80008500:	25450513          	addi	a0,a0,596 # 80009750 <digits+0x48>
    80008504:	fffff097          	auipc	ra,0xfffff
    80008508:	018080e7          	jalr	24(ra) # 8000751c <panic>
    8000850c:	00001517          	auipc	a0,0x1
    80008510:	22c50513          	addi	a0,a0,556 # 80009738 <digits+0x30>
    80008514:	fffff097          	auipc	ra,0xfffff
    80008518:	008080e7          	jalr	8(ra) # 8000751c <panic>

000000008000851c <push_on>:
    8000851c:	fe010113          	addi	sp,sp,-32
    80008520:	00813823          	sd	s0,16(sp)
    80008524:	00113c23          	sd	ra,24(sp)
    80008528:	00913423          	sd	s1,8(sp)
    8000852c:	02010413          	addi	s0,sp,32
    80008530:	100024f3          	csrr	s1,sstatus
    80008534:	100027f3          	csrr	a5,sstatus
    80008538:	0027e793          	ori	a5,a5,2
    8000853c:	10079073          	csrw	sstatus,a5
    80008540:	ffffe097          	auipc	ra,0xffffe
    80008544:	618080e7          	jalr	1560(ra) # 80006b58 <mycpu>
    80008548:	07852783          	lw	a5,120(a0)
    8000854c:	02078663          	beqz	a5,80008578 <push_on+0x5c>
    80008550:	ffffe097          	auipc	ra,0xffffe
    80008554:	608080e7          	jalr	1544(ra) # 80006b58 <mycpu>
    80008558:	07852783          	lw	a5,120(a0)
    8000855c:	01813083          	ld	ra,24(sp)
    80008560:	01013403          	ld	s0,16(sp)
    80008564:	0017879b          	addiw	a5,a5,1
    80008568:	06f52c23          	sw	a5,120(a0)
    8000856c:	00813483          	ld	s1,8(sp)
    80008570:	02010113          	addi	sp,sp,32
    80008574:	00008067          	ret
    80008578:	0014d493          	srli	s1,s1,0x1
    8000857c:	ffffe097          	auipc	ra,0xffffe
    80008580:	5dc080e7          	jalr	1500(ra) # 80006b58 <mycpu>
    80008584:	0014f493          	andi	s1,s1,1
    80008588:	06952e23          	sw	s1,124(a0)
    8000858c:	fc5ff06f          	j	80008550 <push_on+0x34>

0000000080008590 <pop_on>:
    80008590:	ff010113          	addi	sp,sp,-16
    80008594:	00813023          	sd	s0,0(sp)
    80008598:	00113423          	sd	ra,8(sp)
    8000859c:	01010413          	addi	s0,sp,16
    800085a0:	ffffe097          	auipc	ra,0xffffe
    800085a4:	5b8080e7          	jalr	1464(ra) # 80006b58 <mycpu>
    800085a8:	100027f3          	csrr	a5,sstatus
    800085ac:	0027f793          	andi	a5,a5,2
    800085b0:	04078463          	beqz	a5,800085f8 <pop_on+0x68>
    800085b4:	07852783          	lw	a5,120(a0)
    800085b8:	02f05863          	blez	a5,800085e8 <pop_on+0x58>
    800085bc:	fff7879b          	addiw	a5,a5,-1
    800085c0:	06f52c23          	sw	a5,120(a0)
    800085c4:	07853783          	ld	a5,120(a0)
    800085c8:	00079863          	bnez	a5,800085d8 <pop_on+0x48>
    800085cc:	100027f3          	csrr	a5,sstatus
    800085d0:	ffd7f793          	andi	a5,a5,-3
    800085d4:	10079073          	csrw	sstatus,a5
    800085d8:	00813083          	ld	ra,8(sp)
    800085dc:	00013403          	ld	s0,0(sp)
    800085e0:	01010113          	addi	sp,sp,16
    800085e4:	00008067          	ret
    800085e8:	00001517          	auipc	a0,0x1
    800085ec:	19050513          	addi	a0,a0,400 # 80009778 <digits+0x70>
    800085f0:	fffff097          	auipc	ra,0xfffff
    800085f4:	f2c080e7          	jalr	-212(ra) # 8000751c <panic>
    800085f8:	00001517          	auipc	a0,0x1
    800085fc:	16050513          	addi	a0,a0,352 # 80009758 <digits+0x50>
    80008600:	fffff097          	auipc	ra,0xfffff
    80008604:	f1c080e7          	jalr	-228(ra) # 8000751c <panic>

0000000080008608 <__memset>:
    80008608:	ff010113          	addi	sp,sp,-16
    8000860c:	00813423          	sd	s0,8(sp)
    80008610:	01010413          	addi	s0,sp,16
    80008614:	1a060e63          	beqz	a2,800087d0 <__memset+0x1c8>
    80008618:	40a007b3          	neg	a5,a0
    8000861c:	0077f793          	andi	a5,a5,7
    80008620:	00778693          	addi	a3,a5,7
    80008624:	00b00813          	li	a6,11
    80008628:	0ff5f593          	andi	a1,a1,255
    8000862c:	fff6071b          	addiw	a4,a2,-1
    80008630:	1b06e663          	bltu	a3,a6,800087dc <__memset+0x1d4>
    80008634:	1cd76463          	bltu	a4,a3,800087fc <__memset+0x1f4>
    80008638:	1a078e63          	beqz	a5,800087f4 <__memset+0x1ec>
    8000863c:	00b50023          	sb	a1,0(a0)
    80008640:	00100713          	li	a4,1
    80008644:	1ae78463          	beq	a5,a4,800087ec <__memset+0x1e4>
    80008648:	00b500a3          	sb	a1,1(a0)
    8000864c:	00200713          	li	a4,2
    80008650:	1ae78a63          	beq	a5,a4,80008804 <__memset+0x1fc>
    80008654:	00b50123          	sb	a1,2(a0)
    80008658:	00300713          	li	a4,3
    8000865c:	18e78463          	beq	a5,a4,800087e4 <__memset+0x1dc>
    80008660:	00b501a3          	sb	a1,3(a0)
    80008664:	00400713          	li	a4,4
    80008668:	1ae78263          	beq	a5,a4,8000880c <__memset+0x204>
    8000866c:	00b50223          	sb	a1,4(a0)
    80008670:	00500713          	li	a4,5
    80008674:	1ae78063          	beq	a5,a4,80008814 <__memset+0x20c>
    80008678:	00b502a3          	sb	a1,5(a0)
    8000867c:	00700713          	li	a4,7
    80008680:	18e79e63          	bne	a5,a4,8000881c <__memset+0x214>
    80008684:	00b50323          	sb	a1,6(a0)
    80008688:	00700e93          	li	t4,7
    8000868c:	00859713          	slli	a4,a1,0x8
    80008690:	00e5e733          	or	a4,a1,a4
    80008694:	01059e13          	slli	t3,a1,0x10
    80008698:	01c76e33          	or	t3,a4,t3
    8000869c:	01859313          	slli	t1,a1,0x18
    800086a0:	006e6333          	or	t1,t3,t1
    800086a4:	02059893          	slli	a7,a1,0x20
    800086a8:	40f60e3b          	subw	t3,a2,a5
    800086ac:	011368b3          	or	a7,t1,a7
    800086b0:	02859813          	slli	a6,a1,0x28
    800086b4:	0108e833          	or	a6,a7,a6
    800086b8:	03059693          	slli	a3,a1,0x30
    800086bc:	003e589b          	srliw	a7,t3,0x3
    800086c0:	00d866b3          	or	a3,a6,a3
    800086c4:	03859713          	slli	a4,a1,0x38
    800086c8:	00389813          	slli	a6,a7,0x3
    800086cc:	00f507b3          	add	a5,a0,a5
    800086d0:	00e6e733          	or	a4,a3,a4
    800086d4:	000e089b          	sext.w	a7,t3
    800086d8:	00f806b3          	add	a3,a6,a5
    800086dc:	00e7b023          	sd	a4,0(a5)
    800086e0:	00878793          	addi	a5,a5,8
    800086e4:	fed79ce3          	bne	a5,a3,800086dc <__memset+0xd4>
    800086e8:	ff8e7793          	andi	a5,t3,-8
    800086ec:	0007871b          	sext.w	a4,a5
    800086f0:	01d787bb          	addw	a5,a5,t4
    800086f4:	0ce88e63          	beq	a7,a4,800087d0 <__memset+0x1c8>
    800086f8:	00f50733          	add	a4,a0,a5
    800086fc:	00b70023          	sb	a1,0(a4)
    80008700:	0017871b          	addiw	a4,a5,1
    80008704:	0cc77663          	bgeu	a4,a2,800087d0 <__memset+0x1c8>
    80008708:	00e50733          	add	a4,a0,a4
    8000870c:	00b70023          	sb	a1,0(a4)
    80008710:	0027871b          	addiw	a4,a5,2
    80008714:	0ac77e63          	bgeu	a4,a2,800087d0 <__memset+0x1c8>
    80008718:	00e50733          	add	a4,a0,a4
    8000871c:	00b70023          	sb	a1,0(a4)
    80008720:	0037871b          	addiw	a4,a5,3
    80008724:	0ac77663          	bgeu	a4,a2,800087d0 <__memset+0x1c8>
    80008728:	00e50733          	add	a4,a0,a4
    8000872c:	00b70023          	sb	a1,0(a4)
    80008730:	0047871b          	addiw	a4,a5,4
    80008734:	08c77e63          	bgeu	a4,a2,800087d0 <__memset+0x1c8>
    80008738:	00e50733          	add	a4,a0,a4
    8000873c:	00b70023          	sb	a1,0(a4)
    80008740:	0057871b          	addiw	a4,a5,5
    80008744:	08c77663          	bgeu	a4,a2,800087d0 <__memset+0x1c8>
    80008748:	00e50733          	add	a4,a0,a4
    8000874c:	00b70023          	sb	a1,0(a4)
    80008750:	0067871b          	addiw	a4,a5,6
    80008754:	06c77e63          	bgeu	a4,a2,800087d0 <__memset+0x1c8>
    80008758:	00e50733          	add	a4,a0,a4
    8000875c:	00b70023          	sb	a1,0(a4)
    80008760:	0077871b          	addiw	a4,a5,7
    80008764:	06c77663          	bgeu	a4,a2,800087d0 <__memset+0x1c8>
    80008768:	00e50733          	add	a4,a0,a4
    8000876c:	00b70023          	sb	a1,0(a4)
    80008770:	0087871b          	addiw	a4,a5,8
    80008774:	04c77e63          	bgeu	a4,a2,800087d0 <__memset+0x1c8>
    80008778:	00e50733          	add	a4,a0,a4
    8000877c:	00b70023          	sb	a1,0(a4)
    80008780:	0097871b          	addiw	a4,a5,9
    80008784:	04c77663          	bgeu	a4,a2,800087d0 <__memset+0x1c8>
    80008788:	00e50733          	add	a4,a0,a4
    8000878c:	00b70023          	sb	a1,0(a4)
    80008790:	00a7871b          	addiw	a4,a5,10
    80008794:	02c77e63          	bgeu	a4,a2,800087d0 <__memset+0x1c8>
    80008798:	00e50733          	add	a4,a0,a4
    8000879c:	00b70023          	sb	a1,0(a4)
    800087a0:	00b7871b          	addiw	a4,a5,11
    800087a4:	02c77663          	bgeu	a4,a2,800087d0 <__memset+0x1c8>
    800087a8:	00e50733          	add	a4,a0,a4
    800087ac:	00b70023          	sb	a1,0(a4)
    800087b0:	00c7871b          	addiw	a4,a5,12
    800087b4:	00c77e63          	bgeu	a4,a2,800087d0 <__memset+0x1c8>
    800087b8:	00e50733          	add	a4,a0,a4
    800087bc:	00b70023          	sb	a1,0(a4)
    800087c0:	00d7879b          	addiw	a5,a5,13
    800087c4:	00c7f663          	bgeu	a5,a2,800087d0 <__memset+0x1c8>
    800087c8:	00f507b3          	add	a5,a0,a5
    800087cc:	00b78023          	sb	a1,0(a5)
    800087d0:	00813403          	ld	s0,8(sp)
    800087d4:	01010113          	addi	sp,sp,16
    800087d8:	00008067          	ret
    800087dc:	00b00693          	li	a3,11
    800087e0:	e55ff06f          	j	80008634 <__memset+0x2c>
    800087e4:	00300e93          	li	t4,3
    800087e8:	ea5ff06f          	j	8000868c <__memset+0x84>
    800087ec:	00100e93          	li	t4,1
    800087f0:	e9dff06f          	j	8000868c <__memset+0x84>
    800087f4:	00000e93          	li	t4,0
    800087f8:	e95ff06f          	j	8000868c <__memset+0x84>
    800087fc:	00000793          	li	a5,0
    80008800:	ef9ff06f          	j	800086f8 <__memset+0xf0>
    80008804:	00200e93          	li	t4,2
    80008808:	e85ff06f          	j	8000868c <__memset+0x84>
    8000880c:	00400e93          	li	t4,4
    80008810:	e7dff06f          	j	8000868c <__memset+0x84>
    80008814:	00500e93          	li	t4,5
    80008818:	e75ff06f          	j	8000868c <__memset+0x84>
    8000881c:	00600e93          	li	t4,6
    80008820:	e6dff06f          	j	8000868c <__memset+0x84>

0000000080008824 <__memmove>:
    80008824:	ff010113          	addi	sp,sp,-16
    80008828:	00813423          	sd	s0,8(sp)
    8000882c:	01010413          	addi	s0,sp,16
    80008830:	0e060863          	beqz	a2,80008920 <__memmove+0xfc>
    80008834:	fff6069b          	addiw	a3,a2,-1
    80008838:	0006881b          	sext.w	a6,a3
    8000883c:	0ea5e863          	bltu	a1,a0,8000892c <__memmove+0x108>
    80008840:	00758713          	addi	a4,a1,7
    80008844:	00a5e7b3          	or	a5,a1,a0
    80008848:	40a70733          	sub	a4,a4,a0
    8000884c:	0077f793          	andi	a5,a5,7
    80008850:	00f73713          	sltiu	a4,a4,15
    80008854:	00174713          	xori	a4,a4,1
    80008858:	0017b793          	seqz	a5,a5
    8000885c:	00e7f7b3          	and	a5,a5,a4
    80008860:	10078863          	beqz	a5,80008970 <__memmove+0x14c>
    80008864:	00900793          	li	a5,9
    80008868:	1107f463          	bgeu	a5,a6,80008970 <__memmove+0x14c>
    8000886c:	0036581b          	srliw	a6,a2,0x3
    80008870:	fff8081b          	addiw	a6,a6,-1
    80008874:	02081813          	slli	a6,a6,0x20
    80008878:	01d85893          	srli	a7,a6,0x1d
    8000887c:	00858813          	addi	a6,a1,8
    80008880:	00058793          	mv	a5,a1
    80008884:	00050713          	mv	a4,a0
    80008888:	01088833          	add	a6,a7,a6
    8000888c:	0007b883          	ld	a7,0(a5)
    80008890:	00878793          	addi	a5,a5,8
    80008894:	00870713          	addi	a4,a4,8
    80008898:	ff173c23          	sd	a7,-8(a4)
    8000889c:	ff0798e3          	bne	a5,a6,8000888c <__memmove+0x68>
    800088a0:	ff867713          	andi	a4,a2,-8
    800088a4:	02071793          	slli	a5,a4,0x20
    800088a8:	0207d793          	srli	a5,a5,0x20
    800088ac:	00f585b3          	add	a1,a1,a5
    800088b0:	40e686bb          	subw	a3,a3,a4
    800088b4:	00f507b3          	add	a5,a0,a5
    800088b8:	06e60463          	beq	a2,a4,80008920 <__memmove+0xfc>
    800088bc:	0005c703          	lbu	a4,0(a1)
    800088c0:	00e78023          	sb	a4,0(a5)
    800088c4:	04068e63          	beqz	a3,80008920 <__memmove+0xfc>
    800088c8:	0015c603          	lbu	a2,1(a1)
    800088cc:	00100713          	li	a4,1
    800088d0:	00c780a3          	sb	a2,1(a5)
    800088d4:	04e68663          	beq	a3,a4,80008920 <__memmove+0xfc>
    800088d8:	0025c603          	lbu	a2,2(a1)
    800088dc:	00200713          	li	a4,2
    800088e0:	00c78123          	sb	a2,2(a5)
    800088e4:	02e68e63          	beq	a3,a4,80008920 <__memmove+0xfc>
    800088e8:	0035c603          	lbu	a2,3(a1)
    800088ec:	00300713          	li	a4,3
    800088f0:	00c781a3          	sb	a2,3(a5)
    800088f4:	02e68663          	beq	a3,a4,80008920 <__memmove+0xfc>
    800088f8:	0045c603          	lbu	a2,4(a1)
    800088fc:	00400713          	li	a4,4
    80008900:	00c78223          	sb	a2,4(a5)
    80008904:	00e68e63          	beq	a3,a4,80008920 <__memmove+0xfc>
    80008908:	0055c603          	lbu	a2,5(a1)
    8000890c:	00500713          	li	a4,5
    80008910:	00c782a3          	sb	a2,5(a5)
    80008914:	00e68663          	beq	a3,a4,80008920 <__memmove+0xfc>
    80008918:	0065c703          	lbu	a4,6(a1)
    8000891c:	00e78323          	sb	a4,6(a5)
    80008920:	00813403          	ld	s0,8(sp)
    80008924:	01010113          	addi	sp,sp,16
    80008928:	00008067          	ret
    8000892c:	02061713          	slli	a4,a2,0x20
    80008930:	02075713          	srli	a4,a4,0x20
    80008934:	00e587b3          	add	a5,a1,a4
    80008938:	f0f574e3          	bgeu	a0,a5,80008840 <__memmove+0x1c>
    8000893c:	02069613          	slli	a2,a3,0x20
    80008940:	02065613          	srli	a2,a2,0x20
    80008944:	fff64613          	not	a2,a2
    80008948:	00e50733          	add	a4,a0,a4
    8000894c:	00c78633          	add	a2,a5,a2
    80008950:	fff7c683          	lbu	a3,-1(a5)
    80008954:	fff78793          	addi	a5,a5,-1
    80008958:	fff70713          	addi	a4,a4,-1
    8000895c:	00d70023          	sb	a3,0(a4)
    80008960:	fec798e3          	bne	a5,a2,80008950 <__memmove+0x12c>
    80008964:	00813403          	ld	s0,8(sp)
    80008968:	01010113          	addi	sp,sp,16
    8000896c:	00008067          	ret
    80008970:	02069713          	slli	a4,a3,0x20
    80008974:	02075713          	srli	a4,a4,0x20
    80008978:	00170713          	addi	a4,a4,1
    8000897c:	00e50733          	add	a4,a0,a4
    80008980:	00050793          	mv	a5,a0
    80008984:	0005c683          	lbu	a3,0(a1)
    80008988:	00178793          	addi	a5,a5,1
    8000898c:	00158593          	addi	a1,a1,1
    80008990:	fed78fa3          	sb	a3,-1(a5)
    80008994:	fee798e3          	bne	a5,a4,80008984 <__memmove+0x160>
    80008998:	f89ff06f          	j	80008920 <__memmove+0xfc>
	...
