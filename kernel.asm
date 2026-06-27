
kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
    80000000:	0000c117          	auipc	sp,0xc
    80000004:	b8813103          	ld	sp,-1144(sp) # 8000bb88 <_GLOBAL_OFFSET_TABLE_+0x38>
    80000008:	00001537          	lui	a0,0x1
    8000000c:	f14025f3          	csrr	a1,mhartid
    80000010:	00158593          	addi	a1,a1,1
    80000014:	02b50533          	mul	a0,a0,a1
    80000018:	00a10133          	add	sp,sp,a0
    8000001c:	0f5060ef          	jal	ra,80006910 <start>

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

#include "../lib/hw.h"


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
            asm volatile("csrw sstatus, %0" : : "r"(sstatus));
            asm volatile("csrw sepc, %0" : :"r"(sepc));
        }

    }
    else if (scauseValue == 0x8000000000000009UL)
    800011e8:	fff00793          	li	a5,-1
    800011ec:	03f79793          	slli	a5,a5,0x3f
    800011f0:	00978793          	addi	a5,a5,9
    800011f4:	08f71263          	bne	a4,a5,80001278 <handleTrap+0xe0>
    {
        int irq = plic_claim();
    800011f8:	00006097          	auipc	ra,0x6
    800011fc:	f6c080e7          	jalr	-148(ra) # 80007164 <plic_claim>
    80001200:	00050493          	mv	s1,a0
        if (irq == 10) KConsole::getInstance().handleInterrupt();
    80001204:	00a00793          	li	a5,10
    80001208:	36f50e63          	beq	a0,a5,80001584 <handleTrap+0x3ec>
        if (irq != 0) plic_complete(irq);
    8000120c:	06048663          	beqz	s1,80001278 <handleTrap+0xe0>
    80001210:	00048513          	mv	a0,s1
    80001214:	00006097          	auipc	ra,0x6
    80001218:	f88080e7          	jalr	-120(ra) # 8000719c <plic_complete>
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
                void* result = MemoryAllocator::getInstance().mem_alloc(frame->a1);
    80001258:	00002097          	auipc	ra,0x2
    8000125c:	a38080e7          	jalr	-1480(ra) # 80002c90 <_ZN15MemoryAllocator11getInstanceEv>
    80001260:	0284b583          	ld	a1,40(s1)
    80001264:	00002097          	auipc	ra,0x2
    80001268:	a88080e7          	jalr	-1400(ra) # 80002cec <_ZN15MemoryAllocator9mem_allocEm>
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
                    MemoryAllocator::getInstance().mem_free((void*)frame->a1);
    800012a8:	00002097          	auipc	ra,0x2
    800012ac:	9e8080e7          	jalr	-1560(ra) # 80002c90 <_ZN15MemoryAllocator11getInstanceEv>
    800012b0:	0284b583          	ld	a1,40(s1)
    800012b4:	00002097          	auipc	ra,0x2
    800012b8:	ae4080e7          	jalr	-1308(ra) # 80002d98 <_ZN15MemoryAllocator8mem_freeEPv>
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
                unsigned long* stack = (unsigned long*)frame->a4;
    800012d0:	04053b03          	ld	s6,64(a0)
                if (handle == nullptr || body == nullptr || stack == nullptr)
    800012d4:	000a0663          	beqz	s4,800012e0 <handleTrap+0x148>
    800012d8:	000a8463          	beqz	s5,800012e0 <handleTrap+0x148>
    800012dc:	000b1863          	bnez	s6,800012ec <handleTrap+0x154>
                    frame->a0 = (unsigned long)-1;
    800012e0:	fff00793          	li	a5,-1
    800012e4:	02f4b023          	sd	a5,32(s1)
    800012e8:	f89ff06f          	j	80001270 <handleTrap+0xd8>
                    TCB* thread = new TCB(body, arg, stack, false);
    800012ec:	09800513          	li	a0,152
    800012f0:	00001097          	auipc	ra,0x1
    800012f4:	6c4080e7          	jalr	1732(ra) # 800029b4 <_ZN3TCBnwEm>
    800012f8:	00050c13          	mv	s8,a0
    800012fc:	00000713          	li	a4,0
    80001300:	000b0693          	mv	a3,s6
    80001304:	000b8613          	mv	a2,s7
    80001308:	000a8593          	mv	a1,s5
    8000130c:	00001097          	auipc	ra,0x1
    80001310:	500080e7          	jalr	1280(ra) # 8000280c <_ZN3TCBC1EPFvPvES0_Pmb>
                    if (thread == nullptr)
    80001314:	020c0263          	beqz	s8,80001338 <handleTrap+0x1a0>
                        Scheduler::getInstance().put(thread);
    80001318:	00001097          	auipc	ra,0x1
    8000131c:	a24080e7          	jalr	-1500(ra) # 80001d3c <_ZN9Scheduler11getInstanceEv>
    80001320:	000c0593          	mv	a1,s8
    80001324:	00001097          	auipc	ra,0x1
    80001328:	a74080e7          	jalr	-1420(ra) # 80001d98 <_ZN9Scheduler3putEP3TCB>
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
    80001348:	84c7b783          	ld	a5,-1972(a5) # 8000bb90 <_GLOBAL_OFFSET_TABLE_+0x40>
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
    80001364:	5b0080e7          	jalr	1456(ra) # 80002910 <_ZN3TCB8dispatchEv>
    80001368:	f09ff06f          	j	80001270 <handleTrap+0xd8>
                    frame->a0 = (unsigned long)-1;
    8000136c:	fff00793          	li	a5,-1
    80001370:	02f53023          	sd	a5,32(a0)
    80001374:	efdff06f          	j	80001270 <handleTrap+0xd8>
                frame->a0 = 0;
    80001378:	02053023          	sd	zero,32(a0)
                TCB::dispatch();
    8000137c:	00001097          	auipc	ra,0x1
    80001380:	594080e7          	jalr	1428(ra) # 80002910 <_ZN3TCB8dispatchEv>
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
    800013a8:	ad8080e7          	jalr	-1320(ra) # 80002e7c <_ZN10KSemaphorenwEm>
    800013ac:	00050a93          	mv	s5,a0
    800013b0:	000b0593          	mv	a1,s6
    800013b4:	00002097          	auipc	ra,0x2
    800013b8:	aa0080e7          	jalr	-1376(ra) # 80002e54 <_ZN10KSemaphoreC1Ej>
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
    800013f0:	c58080e7          	jalr	-936(ra) # 80003044 <_ZN10KSemaphore5closeEv>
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
    80001414:	d4c080e7          	jalr	-692(ra) # 8000315c <_ZN10KSemaphore4waitEv>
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
    80001438:	de8080e7          	jalr	-536(ra) # 8000321c <_ZN10KSemaphore6signalEv>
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
    80001460:	c5c080e7          	jalr	-932(ra) # 800030b8 <_ZN10KSemaphore6wait_nEj>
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
    80001488:	d04080e7          	jalr	-764(ra) # 80003188 <_ZN10KSemaphore8signal_nEj>
    8000148c:	02a4b023          	sd	a0,32(s1)
    80001490:	de1ff06f          	j	80001270 <handleTrap+0xd8>
                time_t time = (time_t)frame->a1;
    80001494:	02853a03          	ld	s4,40(a0)
                int result = SleepQueue::getInstance().put(TCB::getRunning(),
    80001498:	00001097          	auipc	ra,0x1
    8000149c:	0b4080e7          	jalr	180(ra) # 8000254c <_ZN10SleepQueue11getInstanceEv>
    800014a0:	000a0613          	mv	a2,s4
    800014a4:	0000a797          	auipc	a5,0xa
    800014a8:	6ec7b783          	ld	a5,1772(a5) # 8000bb90 <_GLOBAL_OFFSET_TABLE_+0x40>
    800014ac:	0007b583          	ld	a1,0(a5)
    800014b0:	00001097          	auipc	ra,0x1
    800014b4:	154080e7          	jalr	340(ra) # 80002604 <_ZN10SleepQueue3putEP3TCBm>
    800014b8:	00050a13          	mv	s4,a0
                if (result == 0) TCB::dispatch();
    800014bc:	00050663          	beqz	a0,800014c8 <handleTrap+0x330>
                frame->a0 = (unsigned long)result;
    800014c0:	0344b023          	sd	s4,32(s1)
                break;
    800014c4:	dadff06f          	j	80001270 <handleTrap+0xd8>
                if (result == 0) TCB::dispatch();
    800014c8:	00001097          	auipc	ra,0x1
    800014cc:	448080e7          	jalr	1096(ra) # 80002910 <_ZN3TCB8dispatchEv>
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
    80001524:	02c080e7          	jalr	44(ra) # 8000254c <_ZN10SleepQueue11getInstanceEv>
    80001528:	00001097          	auipc	ra,0x1
    8000152c:	1bc080e7          	jalr	444(ra) # 800026e4 <_ZN10SleepQueue4tickEv>
        TCB::timeSliceCounter++;
    80001530:	0000a717          	auipc	a4,0xa
    80001534:	64073703          	ld	a4,1600(a4) # 8000bb70 <_GLOBAL_OFFSET_TABLE_+0x20>
    80001538:	00073783          	ld	a5,0(a4)
    8000153c:	00178793          	addi	a5,a5,1
    80001540:	00f73023          	sd	a5,0(a4)
        return running;
    80001544:	0000a717          	auipc	a4,0xa
    80001548:	64c73703          	ld	a4,1612(a4) # 8000bb90 <_GLOBAL_OFFSET_TABLE_+0x40>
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
    80001568:	60c7b783          	ld	a5,1548(a5) # 8000bb70 <_GLOBAL_OFFSET_TABLE_+0x20>
    8000156c:	0007b023          	sd	zero,0(a5)
            TCB::dispatch();
    80001570:	00001097          	auipc	ra,0x1
    80001574:	3a0080e7          	jalr	928(ra) # 80002910 <_ZN3TCB8dispatchEv>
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
    800015a4:	514080e7          	jalr	1300(ra) # 80002ab4 <_ZN3TCBdlEPv>
    800015a8:	00048513          	mv	a0,s1
    800015ac:	0000c097          	auipc	ra,0xc
    800015b0:	a0c080e7          	jalr	-1524(ra) # 8000cfb8 <_Unwind_Resume>
    800015b4:	00050493          	mv	s1,a0
                    KSemaphore* semaphore = new KSemaphore(init);
    800015b8:	000a8513          	mv	a0,s5
    800015bc:	00002097          	auipc	ra,0x2
    800015c0:	904080e7          	jalr	-1788(ra) # 80002ec0 <_ZN10KSemaphoredlEPv>
    800015c4:	00048513          	mv	a0,s1
    800015c8:	0000c097          	auipc	ra,0xc
    800015cc:	9f0080e7          	jalr	-1552(ra) # 8000cfb8 <_Unwind_Resume>

00000000800015d0 <_Z14initializeTrapv>:

void initializeTrap()
{
    800015d0:	ff010113          	addi	sp,sp,-16
    800015d4:	00813423          	sd	s0,8(sp)
    800015d8:	01010413          	addi	s0,sp,16
    unsigned long trapAddress = (unsigned long) trapEntry;
    800015dc:	0000a797          	auipc	a5,0xa
    800015e0:	59c7b783          	ld	a5,1436(a5) # 8000bb78 <_GLOBAL_OFFSET_TABLE_+0x28>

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
    80001978:	180080e7          	jalr	384(ra) # 80002af4 <_ZN13ConsoleBufferC1Ev>
    8000197c:	10c48513          	addi	a0,s1,268
    80001980:	00001097          	auipc	ra,0x1
    80001984:	174080e7          	jalr	372(ra) # 80002af4 <_ZN13ConsoleBufferC1Ev>
    80001988:	00000593          	li	a1,0
    8000198c:	21848513          	addi	a0,s1,536
    80001990:	00001097          	auipc	ra,0x1
    80001994:	4c4080e7          	jalr	1220(ra) # 80002e54 <_ZN10KSemaphoreC1Ej>
    80001998:	10000593          	li	a1,256
    8000199c:	23048513          	addi	a0,s1,560
    800019a0:	00001097          	auipc	ra,0x1
    800019a4:	4b4080e7          	jalr	1204(ra) # 80002e54 <_ZN10KSemaphoreC1Ej>
    800019a8:	00000593          	li	a1,0
    800019ac:	24848513          	addi	a0,s1,584
    800019b0:	00001097          	auipc	ra,0x1
    800019b4:	4a4080e7          	jalr	1188(ra) # 80002e54 <_ZN10KSemaphoreC1Ej>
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
    800019d0:	2147c783          	lbu	a5,532(a5) # 8000bbe0 <_ZGVZN8KConsole11getInstanceEvE8instance>
    800019d4:	00078863          	beqz	a5,800019e4 <_ZN8KConsole11getInstanceEv+0x18>
    return instance;
}
    800019d8:	0000a517          	auipc	a0,0xa
    800019dc:	21050513          	addi	a0,a0,528 # 8000bbe8 <_ZZN8KConsole11getInstanceEvE8instance>
    800019e0:	00008067          	ret
{
    800019e4:	ff010113          	addi	sp,sp,-16
    800019e8:	00113423          	sd	ra,8(sp)
    800019ec:	00813023          	sd	s0,0(sp)
    800019f0:	01010413          	addi	s0,sp,16
    static KConsole instance;
    800019f4:	0000a517          	auipc	a0,0xa
    800019f8:	1f450513          	addi	a0,a0,500 # 8000bbe8 <_ZZN8KConsole11getInstanceEvE8instance>
    800019fc:	00000097          	auipc	ra,0x0
    80001a00:	f60080e7          	jalr	-160(ra) # 8000195c <_ZN8KConsoleC1Ev>
    80001a04:	00100793          	li	a5,1
    80001a08:	0000a717          	auipc	a4,0xa
    80001a0c:	1cf70c23          	sb	a5,472(a4) # 8000bbe0 <_ZGVZN8KConsole11getInstanceEvE8instance>
}
    80001a10:	0000a517          	auipc	a0,0xa
    80001a14:	1d850513          	addi	a0,a0,472 # 8000bbe8 <_ZZN8KConsole11getInstanceEvE8instance>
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
    80001a50:	1347b783          	ld	a5,308(a5) # 8000bb80 <_GLOBAL_OFFSET_TABLE_+0x30>
    80001a54:	0007b783          	ld	a5,0(a5)
    80001a58:	fdf44703          	lbu	a4,-33(s0)
    80001a5c:	00e78023          	sb	a4,0(a5)
        console.outputItems.wait();
    80001a60:	21848513          	addi	a0,s1,536
    80001a64:	00001097          	auipc	ra,0x1
    80001a68:	6f8080e7          	jalr	1784(ra) # 8000315c <_ZN10KSemaphore4waitEv>
        console.outputBuffer.get(c);
    80001a6c:	fdf40593          	addi	a1,s0,-33
    80001a70:	00048513          	mv	a0,s1
    80001a74:	00001097          	auipc	ra,0x1
    80001a78:	160080e7          	jalr	352(ra) # 80002bd4 <_ZN13ConsoleBuffer3getERc>
        console.outputSpace.signal();
    80001a7c:	23048513          	addi	a0,s1,560
    80001a80:	00001097          	auipc	ra,0x1
    80001a84:	79c080e7          	jalr	1948(ra) # 8000321c <_ZN10KSemaphore6signalEv>
        while ((*(volatile unsigned char*)CONSOLE_STATUS & (1 << 5)) == 0)
    80001a88:	0000a797          	auipc	a5,0xa
    80001a8c:	0d87b783          	ld	a5,216(a5) # 8000bb60 <_GLOBAL_OFFSET_TABLE_+0x10>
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
    80001ac8:	1cc080e7          	jalr	460(ra) # 80002c90 <_ZN15MemoryAllocator11getInstanceEv>
    80001acc:	04000593          	li	a1,64
    80001ad0:	00001097          	auipc	ra,0x1
    80001ad4:	21c080e7          	jalr	540(ra) # 80002cec <_ZN15MemoryAllocator9mem_allocEm>
    if (!stackBase) return -1;
    80001ad8:	08050863          	beqz	a0,80001b68 <_ZN8KConsole17initializeKThreadEv+0xc0>
    80001adc:	00050493          	mv	s1,a0
    unsigned long* stackTop = (unsigned long*)((char*)stackBase + DEFAULT_STACK_SIZE);
    80001ae0:	000019b7          	lui	s3,0x1
    80001ae4:	013509b3          	add	s3,a0,s3
        stackTop, true);
    80001ae8:	09800513          	li	a0,152
    80001aec:	00001097          	auipc	ra,0x1
    80001af0:	ec8080e7          	jalr	-312(ra) # 800029b4 <_ZN3TCBnwEm>
    80001af4:	00050913          	mv	s2,a0
    80001af8:	00100713          	li	a4,1
    80001afc:	00098693          	mv	a3,s3
    80001b00:	00000613          	li	a2,0
    80001b04:	00000597          	auipc	a1,0x0
    80001b08:	f2458593          	addi	a1,a1,-220 # 80001a28 <_ZN8KConsole14outputConsumerEPv>
    80001b0c:	00001097          	auipc	ra,0x1
    80001b10:	d00080e7          	jalr	-768(ra) # 8000280c <_ZN3TCBC1EPFvPvES0_Pmb>
    if (!outputThread)
    80001b14:	02090c63          	beqz	s2,80001b4c <_ZN8KConsole17initializeKThreadEv+0xa4>
    Scheduler::getInstance().put(outputThread);
    80001b18:	00000097          	auipc	ra,0x0
    80001b1c:	224080e7          	jalr	548(ra) # 80001d3c <_ZN9Scheduler11getInstanceEv>
    80001b20:	00090593          	mv	a1,s2
    80001b24:	00000097          	auipc	ra,0x0
    80001b28:	274080e7          	jalr	628(ra) # 80001d98 <_ZN9Scheduler3putEP3TCB>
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
    80001b50:	144080e7          	jalr	324(ra) # 80002c90 <_ZN15MemoryAllocator11getInstanceEv>
    80001b54:	00048593          	mv	a1,s1
    80001b58:	00001097          	auipc	ra,0x1
    80001b5c:	240080e7          	jalr	576(ra) # 80002d98 <_ZN15MemoryAllocator8mem_freeEPv>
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
    80001b7c:	f3c080e7          	jalr	-196(ra) # 80002ab4 <_ZN3TCBdlEPv>
    80001b80:	00048513          	mv	a0,s1
    80001b84:	0000b097          	auipc	ra,0xb
    80001b88:	434080e7          	jalr	1076(ra) # 8000cfb8 <_Unwind_Resume>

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
    80001bb4:	5ac080e7          	jalr	1452(ra) # 8000315c <_ZN10KSemaphore4waitEv>
    outputBuffer.put(c);
    80001bb8:	00090593          	mv	a1,s2
    80001bbc:	00048513          	mv	a0,s1
    80001bc0:	00001097          	auipc	ra,0x1
    80001bc4:	f9c080e7          	jalr	-100(ra) # 80002b5c <_ZN13ConsoleBuffer3putEc>
    outputItems.signal();
    80001bc8:	21848513          	addi	a0,s1,536
    80001bcc:	00001097          	auipc	ra,0x1
    80001bd0:	650080e7          	jalr	1616(ra) # 8000321c <_ZN10KSemaphore6signalEv>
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
    80001c0c:	554080e7          	jalr	1364(ra) # 8000315c <_ZN10KSemaphore4waitEv>
    char c;
    inputBuffer.get(c);
    80001c10:	fdf40593          	addi	a1,s0,-33
    80001c14:	10c48513          	addi	a0,s1,268
    80001c18:	00001097          	auipc	ra,0x1
    80001c1c:	fbc080e7          	jalr	-68(ra) # 80002bd4 <_ZN13ConsoleBuffer3getERc>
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
    80001c5c:	f087b783          	ld	a5,-248(a5) # 8000bb60 <_GLOBAL_OFFSET_TABLE_+0x10>
    80001c60:	0007b783          	ld	a5,0(a5)
    80001c64:	0007c783          	lbu	a5,0(a5)
    80001c68:	0017f793          	andi	a5,a5,1
    80001c6c:	04078663          	beqz	a5,80001cb8 <_ZN8KConsole15handleInterruptEv+0x80>
    {
        char c = *(volatile unsigned char*)CONSOLE_RX_DATA;
    80001c70:	0000a797          	auipc	a5,0xa
    80001c74:	ee87b783          	ld	a5,-280(a5) # 8000bb58 <_GLOBAL_OFFSET_TABLE_+0x8>
    80001c78:	0007b783          	ld	a5,0(a5)
    80001c7c:	0007c583          	lbu	a1,0(a5)
    80001c80:	0ff5f493          	andi	s1,a1,255

        if (!inputBuffer.isFull())
    80001c84:	10c98913          	addi	s2,s3,268 # 110c <_entry-0x7fffeef4>
    80001c88:	00090513          	mv	a0,s2
    80001c8c:	00001097          	auipc	ra,0x1
    80001c90:	eac080e7          	jalr	-340(ra) # 80002b38 <_ZNK13ConsoleBuffer6isFullEv>
    80001c94:	fc0512e3          	bnez	a0,80001c58 <_ZN8KConsole15handleInterruptEv+0x20>
        {
            inputBuffer.put(c);
    80001c98:	00048593          	mv	a1,s1
    80001c9c:	00090513          	mv	a0,s2
    80001ca0:	00001097          	auipc	ra,0x1
    80001ca4:	ebc080e7          	jalr	-324(ra) # 80002b5c <_ZN13ConsoleBuffer3putEc>
            inputItems.signal();
    80001ca8:	24898513          	addi	a0,s3,584
    80001cac:	00001097          	auipc	ra,0x1
    80001cb0:	570080e7          	jalr	1392(ra) # 8000321c <_ZN10KSemaphore6signalEv>
    80001cb4:	fa5ff06f          	j	80001c58 <_ZN8KConsole15handleInterruptEv+0x20>
        }
    }
}
    80001cb8:	02813083          	ld	ra,40(sp)
    80001cbc:	02013403          	ld	s0,32(sp)
    80001cc0:	01813483          	ld	s1,24(sp)
    80001cc4:	01013903          	ld	s2,16(sp)
    80001cc8:	00813983          	ld	s3,8(sp)
    80001ccc:	03010113          	addi	sp,sp,48
    80001cd0:	00008067          	ret

0000000080001cd4 <_ZN8KConsole5flushEv>:

void KConsole::flush()
{
    80001cd4:	fe010113          	addi	sp,sp,-32
    80001cd8:	00113c23          	sd	ra,24(sp)
    80001cdc:	00813823          	sd	s0,16(sp)
    80001ce0:	00913423          	sd	s1,8(sp)
    80001ce4:	02010413          	addi	s0,sp,32
    80001ce8:	00050493          	mv	s1,a0
    while (!outputBuffer.isEmpty())
    80001cec:	00048513          	mv	a0,s1
    80001cf0:	00001097          	auipc	ra,0x1
    80001cf4:	e28080e7          	jalr	-472(ra) # 80002b18 <_ZNK13ConsoleBuffer7isEmptyEv>
    80001cf8:	00051863          	bnez	a0,80001d08 <_ZN8KConsole5flushEv+0x34>
    {
        TCB::dispatch();
    80001cfc:	00001097          	auipc	ra,0x1
    80001d00:	c14080e7          	jalr	-1004(ra) # 80002910 <_ZN3TCB8dispatchEv>
    while (!outputBuffer.isEmpty())
    80001d04:	fe9ff06f          	j	80001cec <_ZN8KConsole5flushEv+0x18>
    }
}
    80001d08:	01813083          	ld	ra,24(sp)
    80001d0c:	01013403          	ld	s0,16(sp)
    80001d10:	00813483          	ld	s1,8(sp)
    80001d14:	02010113          	addi	sp,sp,32
    80001d18:	00008067          	ret

0000000080001d1c <_ZN9SchedulerC1Ev>:
#include "../h/Scheduler.hpp"

Scheduler::Scheduler()
    80001d1c:	ff010113          	addi	sp,sp,-16
    80001d20:	00813423          	sd	s0,8(sp)
    80001d24:	01010413          	addi	s0,sp,16
    : head(nullptr), tail(nullptr) {}
    80001d28:	00053023          	sd	zero,0(a0)
    80001d2c:	00053423          	sd	zero,8(a0)
    80001d30:	00813403          	ld	s0,8(sp)
    80001d34:	01010113          	addi	sp,sp,16
    80001d38:	00008067          	ret

0000000080001d3c <_ZN9Scheduler11getInstanceEv>:

Scheduler& Scheduler::getInstance()
{
    static Scheduler instance;
    80001d3c:	0000a797          	auipc	a5,0xa
    80001d40:	10c7c783          	lbu	a5,268(a5) # 8000be48 <_ZGVZN9Scheduler11getInstanceEvE8instance>
    80001d44:	00078863          	beqz	a5,80001d54 <_ZN9Scheduler11getInstanceEv+0x18>
    return instance;
}
    80001d48:	0000a517          	auipc	a0,0xa
    80001d4c:	10850513          	addi	a0,a0,264 # 8000be50 <_ZZN9Scheduler11getInstanceEvE8instance>
    80001d50:	00008067          	ret
{
    80001d54:	ff010113          	addi	sp,sp,-16
    80001d58:	00113423          	sd	ra,8(sp)
    80001d5c:	00813023          	sd	s0,0(sp)
    80001d60:	01010413          	addi	s0,sp,16
    static Scheduler instance;
    80001d64:	0000a517          	auipc	a0,0xa
    80001d68:	0ec50513          	addi	a0,a0,236 # 8000be50 <_ZZN9Scheduler11getInstanceEvE8instance>
    80001d6c:	00000097          	auipc	ra,0x0
    80001d70:	fb0080e7          	jalr	-80(ra) # 80001d1c <_ZN9SchedulerC1Ev>
    80001d74:	00100793          	li	a5,1
    80001d78:	0000a717          	auipc	a4,0xa
    80001d7c:	0cf70823          	sb	a5,208(a4) # 8000be48 <_ZGVZN9Scheduler11getInstanceEvE8instance>
}
    80001d80:	0000a517          	auipc	a0,0xa
    80001d84:	0d050513          	addi	a0,a0,208 # 8000be50 <_ZZN9Scheduler11getInstanceEvE8instance>
    80001d88:	00813083          	ld	ra,8(sp)
    80001d8c:	00013403          	ld	s0,0(sp)
    80001d90:	01010113          	addi	sp,sp,16
    80001d94:	00008067          	ret

0000000080001d98 <_ZN9Scheduler3putEP3TCB>:

void Scheduler::put(TCB* thread)
{
    80001d98:	fe010113          	addi	sp,sp,-32
    80001d9c:	00113c23          	sd	ra,24(sp)
    80001da0:	00813823          	sd	s0,16(sp)
    80001da4:	00913423          	sd	s1,8(sp)
    80001da8:	01213023          	sd	s2,0(sp)
    80001dac:	02010413          	addi	s0,sp,32
    80001db0:	00050493          	mv	s1,a0
    80001db4:	00058913          	mv	s2,a1
    size_t size = (sizeof(Node) + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;
    Node* node = (Node*)MemoryAllocator::getInstance().mem_alloc(size);
    80001db8:	00001097          	auipc	ra,0x1
    80001dbc:	ed8080e7          	jalr	-296(ra) # 80002c90 <_ZN15MemoryAllocator11getInstanceEv>
    80001dc0:	00100593          	li	a1,1
    80001dc4:	00001097          	auipc	ra,0x1
    80001dc8:	f28080e7          	jalr	-216(ra) # 80002cec <_ZN15MemoryAllocator9mem_allocEm>

    if (!node) return;
    80001dcc:	02050063          	beqz	a0,80001dec <_ZN9Scheduler3putEP3TCB+0x54>
    node->thread = thread;
    80001dd0:	01253023          	sd	s2,0(a0)
    node->next = nullptr;
    80001dd4:	00053423          	sd	zero,8(a0)

    if (!head)
    80001dd8:	0004b783          	ld	a5,0(s1)
    80001ddc:	02078463          	beqz	a5,80001e04 <_ZN9Scheduler3putEP3TCB+0x6c>
    {
        head = tail = node;
    }else
    {
        tail->next = node;
    80001de0:	0084b783          	ld	a5,8(s1)
    80001de4:	00a7b423          	sd	a0,8(a5)
        tail = node;
    80001de8:	00a4b423          	sd	a0,8(s1)
    }
}
    80001dec:	01813083          	ld	ra,24(sp)
    80001df0:	01013403          	ld	s0,16(sp)
    80001df4:	00813483          	ld	s1,8(sp)
    80001df8:	00013903          	ld	s2,0(sp)
    80001dfc:	02010113          	addi	sp,sp,32
    80001e00:	00008067          	ret
        head = tail = node;
    80001e04:	00a4b423          	sd	a0,8(s1)
    80001e08:	00a4b023          	sd	a0,0(s1)
    80001e0c:	fe1ff06f          	j	80001dec <_ZN9Scheduler3putEP3TCB+0x54>

0000000080001e10 <_ZN9Scheduler3getEv>:

TCB* Scheduler::get()
{
    80001e10:	fe010113          	addi	sp,sp,-32
    80001e14:	00113c23          	sd	ra,24(sp)
    80001e18:	00813823          	sd	s0,16(sp)
    80001e1c:	00913423          	sd	s1,8(sp)
    80001e20:	01213023          	sd	s2,0(sp)
    80001e24:	02010413          	addi	s0,sp,32
    if (!head) return nullptr;
    80001e28:	00053483          	ld	s1,0(a0)
    80001e2c:	04048863          	beqz	s1,80001e7c <_ZN9Scheduler3getEv+0x6c>

    Node* currentNode = head;
    TCB* currentThread = currentNode->thread;
    80001e30:	0004b903          	ld	s2,0(s1)

    if (head->next) head = head->next;
    80001e34:	0084b783          	ld	a5,8(s1)
    80001e38:	02078c63          	beqz	a5,80001e70 <_ZN9Scheduler3getEv+0x60>
    80001e3c:	00f53023          	sd	a5,0(a0)
        head = nullptr;
        tail = nullptr;
    }


    MemoryAllocator::getInstance().mem_free((void*)currentNode);
    80001e40:	00001097          	auipc	ra,0x1
    80001e44:	e50080e7          	jalr	-432(ra) # 80002c90 <_ZN15MemoryAllocator11getInstanceEv>
    80001e48:	00048593          	mv	a1,s1
    80001e4c:	00001097          	auipc	ra,0x1
    80001e50:	f4c080e7          	jalr	-180(ra) # 80002d98 <_ZN15MemoryAllocator8mem_freeEPv>
    return currentThread;

    80001e54:	00090513          	mv	a0,s2
    80001e58:	01813083          	ld	ra,24(sp)
    80001e5c:	01013403          	ld	s0,16(sp)
    80001e60:	00813483          	ld	s1,8(sp)
    80001e64:	00013903          	ld	s2,0(sp)
    80001e68:	02010113          	addi	sp,sp,32
    80001e6c:	00008067          	ret
        head = nullptr;
    80001e70:	00053023          	sd	zero,0(a0)
        tail = nullptr;
    80001e74:	00053423          	sd	zero,8(a0)
    80001e78:	fc9ff06f          	j	80001e40 <_ZN9Scheduler3getEv+0x30>
    if (!head) return nullptr;
    80001e7c:	00048913          	mv	s2,s1
    80001e80:	fd5ff06f          	j	80001e54 <_ZN9Scheduler3getEv+0x44>

0000000080001e84 <main>:
        userMainFinished = true;
    }
};

int main()
{
    80001e84:	fe010113          	addi	sp,sp,-32
    80001e88:	00113c23          	sd	ra,24(sp)
    80001e8c:	00813823          	sd	s0,16(sp)
    80001e90:	00913423          	sd	s1,8(sp)
    80001e94:	01213023          	sd	s2,0(sp)
    80001e98:	02010413          	addi	s0,sp,32
    initializeTrap();
    80001e9c:	fffff097          	auipc	ra,0xfffff
    80001ea0:	734080e7          	jalr	1844(ra) # 800015d0 <_Z14initializeTrapv>

    TCB* mainThread = new TCB();
    80001ea4:	09800513          	li	a0,152
    80001ea8:	00001097          	auipc	ra,0x1
    80001eac:	b0c080e7          	jalr	-1268(ra) # 800029b4 <_ZN3TCBnwEm>
    80001eb0:	00050493          	mv	s1,a0
    80001eb4:	00001097          	auipc	ra,0x1
    80001eb8:	8e4080e7          	jalr	-1820(ra) # 80002798 <_ZN3TCBC1Ev>

    if (mainThread == nullptr)
    80001ebc:	0e048263          	beqz	s1,80001fa0 <main+0x11c>
        return running;
    }

    static void setRunning(TCB* newRunning)
    {
        running = newRunning;
    80001ec0:	0000a797          	auipc	a5,0xa
    80001ec4:	cd07b783          	ld	a5,-816(a5) # 8000bb90 <_GLOBAL_OFFSET_TABLE_+0x40>
    80001ec8:	0097b023          	sd	s1,0(a5)
        return -1;
    }

    TCB::setRunning(mainThread);

    if (TCB::initializeIdle() < 0)
    80001ecc:	00001097          	auipc	ra,0x1
    80001ed0:	b2c080e7          	jalr	-1236(ra) # 800029f8 <_ZN3TCB14initializeIdleEv>
    80001ed4:	0c054a63          	bltz	a0,80001fa8 <main+0x124>
    {
        return -1;
    }

    if (KConsole::getInstance().initializeKThread() < 0)
    80001ed8:	00000097          	auipc	ra,0x0
    80001edc:	af4080e7          	jalr	-1292(ra) # 800019cc <_ZN8KConsole11getInstanceEv>
    80001ee0:	00000097          	auipc	ra,0x0
    80001ee4:	bc8080e7          	jalr	-1080(ra) # 80001aa8 <_ZN8KConsole17initializeKThreadEv>
    80001ee8:	0c054463          	bltz	a0,80001fb0 <main+0x12c>
    {
        return -1;
    }

    UserMainThread* userThread = new UserMainThread();
    80001eec:	02000513          	li	a0,32
    80001ef0:	00000097          	auipc	ra,0x0
    80001ef4:	254080e7          	jalr	596(ra) # 80002144 <_Znwm>
    80001ef8:	00050493          	mv	s1,a0
    80001efc:	00053023          	sd	zero,0(a0)
    80001f00:	00053423          	sd	zero,8(a0)
    80001f04:	00053823          	sd	zero,16(a0)
    80001f08:	00053c23          	sd	zero,24(a0)
class UserMainThread : public Thread
    80001f0c:	00000097          	auipc	ra,0x0
    80001f10:	370080e7          	jalr	880(ra) # 8000227c <_ZN6ThreadC1Ev>
    80001f14:	0000a797          	auipc	a5,0xa
    80001f18:	a0478793          	addi	a5,a5,-1532 # 8000b918 <_ZTV14UserMainThread+0x10>
    80001f1c:	00f4b023          	sd	a5,0(s1)

    if (userThread == nullptr)
    80001f20:	08048c63          	beqz	s1,80001fb8 <main+0x134>
    {
        return -1;
    }

    if (userThread->start() < 0)
    80001f24:	00048513          	mv	a0,s1
    80001f28:	00000097          	auipc	ra,0x0
    80001f2c:	384080e7          	jalr	900(ra) # 800022ac <_ZN6Thread5startEv>
    80001f30:	00054e63          	bltz	a0,80001f4c <main+0xc8>
    {
        delete userThread;
        return -1;
    }

    while (!userMainFinished)
    80001f34:	0000a797          	auipc	a5,0xa
    80001f38:	f2c7c783          	lbu	a5,-212(a5) # 8000be60 <_ZL16userMainFinished>
    80001f3c:	02079463          	bnez	a5,80001f64 <main+0xe0>
    {
        Thread::dispatch();
    80001f40:	00000097          	auipc	ra,0x0
    80001f44:	3b4080e7          	jalr	948(ra) # 800022f4 <_ZN6Thread8dispatchEv>
    while (!userMainFinished)
    80001f48:	fedff06f          	j	80001f34 <main+0xb0>
        delete userThread;
    80001f4c:	0004b783          	ld	a5,0(s1)
    80001f50:	0087b783          	ld	a5,8(a5)
    80001f54:	00048513          	mv	a0,s1
    80001f58:	000780e7          	jalr	a5
        return -1;
    80001f5c:	fff00513          	li	a0,-1
    80001f60:	0280006f          	j	80001f88 <main+0x104>
    }

    KConsole::getInstance().flush();
    80001f64:	00000097          	auipc	ra,0x0
    80001f68:	a68080e7          	jalr	-1432(ra) # 800019cc <_ZN8KConsole11getInstanceEv>
    80001f6c:	00000097          	auipc	ra,0x0
    80001f70:	d68080e7          	jalr	-664(ra) # 80001cd4 <_ZN8KConsole5flushEv>

    delete userThread;
    80001f74:	0004b783          	ld	a5,0(s1)
    80001f78:	0087b783          	ld	a5,8(a5)
    80001f7c:	00048513          	mv	a0,s1
    80001f80:	000780e7          	jalr	a5

    return 0;
    80001f84:	00000513          	li	a0,0
    80001f88:	01813083          	ld	ra,24(sp)
    80001f8c:	01013403          	ld	s0,16(sp)
    80001f90:	00813483          	ld	s1,8(sp)
    80001f94:	00013903          	ld	s2,0(sp)
    80001f98:	02010113          	addi	sp,sp,32
    80001f9c:	00008067          	ret
        return -1;
    80001fa0:	fff00513          	li	a0,-1
    80001fa4:	fe5ff06f          	j	80001f88 <main+0x104>
        return -1;
    80001fa8:	fff00513          	li	a0,-1
    80001fac:	fddff06f          	j	80001f88 <main+0x104>
        return -1;
    80001fb0:	fff00513          	li	a0,-1
    80001fb4:	fd5ff06f          	j	80001f88 <main+0x104>
        return -1;
    80001fb8:	fff00513          	li	a0,-1
    80001fbc:	fcdff06f          	j	80001f88 <main+0x104>
    80001fc0:	00050913          	mv	s2,a0
    TCB* mainThread = new TCB();
    80001fc4:	00048513          	mv	a0,s1
    80001fc8:	00001097          	auipc	ra,0x1
    80001fcc:	aec080e7          	jalr	-1300(ra) # 80002ab4 <_ZN3TCBdlEPv>
    80001fd0:	00090513          	mv	a0,s2
    80001fd4:	0000b097          	auipc	ra,0xb
    80001fd8:	fe4080e7          	jalr	-28(ra) # 8000cfb8 <_Unwind_Resume>
    80001fdc:	00050913          	mv	s2,a0
    UserMainThread* userThread = new UserMainThread();
    80001fe0:	00048513          	mv	a0,s1
    80001fe4:	00000097          	auipc	ra,0x0
    80001fe8:	188080e7          	jalr	392(ra) # 8000216c <_ZdlPv>
    80001fec:	00090513          	mv	a0,s2
    80001ff0:	0000b097          	auipc	ra,0xb
    80001ff4:	fc8080e7          	jalr	-56(ra) # 8000cfb8 <_Unwind_Resume>

0000000080001ff8 <_ZN14UserMainThread3runEv>:
    void run() override
    80001ff8:	ff010113          	addi	sp,sp,-16
    80001ffc:	00113423          	sd	ra,8(sp)
    80002000:	00813023          	sd	s0,0(sp)
    80002004:	01010413          	addi	s0,sp,16
        userMain();
    80002008:	00004097          	auipc	ra,0x4
    8000200c:	d80080e7          	jalr	-640(ra) # 80005d88 <_Z8userMainv>
        userMainFinished = true;
    80002010:	00100793          	li	a5,1
    80002014:	0000a717          	auipc	a4,0xa
    80002018:	e4f70623          	sb	a5,-436(a4) # 8000be60 <_ZL16userMainFinished>
    }
    8000201c:	00813083          	ld	ra,8(sp)
    80002020:	00013403          	ld	s0,0(sp)
    80002024:	01010113          	addi	sp,sp,16
    80002028:	00008067          	ret

000000008000202c <_ZN14UserMainThreadD1Ev>:
class UserMainThread : public Thread
    8000202c:	ff010113          	addi	sp,sp,-16
    80002030:	00113423          	sd	ra,8(sp)
    80002034:	00813023          	sd	s0,0(sp)
    80002038:	01010413          	addi	s0,sp,16
    8000203c:	0000a797          	auipc	a5,0xa
    80002040:	8dc78793          	addi	a5,a5,-1828 # 8000b918 <_ZTV14UserMainThread+0x10>
    80002044:	00f53023          	sd	a5,0(a0)
    80002048:	00000097          	auipc	ra,0x0
    8000204c:	064080e7          	jalr	100(ra) # 800020ac <_ZN6ThreadD1Ev>
    80002050:	00813083          	ld	ra,8(sp)
    80002054:	00013403          	ld	s0,0(sp)
    80002058:	01010113          	addi	sp,sp,16
    8000205c:	00008067          	ret

0000000080002060 <_ZN14UserMainThreadD0Ev>:
    80002060:	fe010113          	addi	sp,sp,-32
    80002064:	00113c23          	sd	ra,24(sp)
    80002068:	00813823          	sd	s0,16(sp)
    8000206c:	00913423          	sd	s1,8(sp)
    80002070:	02010413          	addi	s0,sp,32
    80002074:	00050493          	mv	s1,a0
    80002078:	0000a797          	auipc	a5,0xa
    8000207c:	8a078793          	addi	a5,a5,-1888 # 8000b918 <_ZTV14UserMainThread+0x10>
    80002080:	00f53023          	sd	a5,0(a0)
    80002084:	00000097          	auipc	ra,0x0
    80002088:	028080e7          	jalr	40(ra) # 800020ac <_ZN6ThreadD1Ev>
    8000208c:	00048513          	mv	a0,s1
    80002090:	00000097          	auipc	ra,0x0
    80002094:	0dc080e7          	jalr	220(ra) # 8000216c <_ZdlPv>
    80002098:	01813083          	ld	ra,24(sp)
    8000209c:	01013403          	ld	s0,16(sp)
    800020a0:	00813483          	ld	s1,8(sp)
    800020a4:	02010113          	addi	sp,sp,32
    800020a8:	00008067          	ret

00000000800020ac <_ZN6ThreadD1Ev>:
    myHandle(nullptr),
    body(nullptr),
    arg(nullptr)
{}

Thread::~Thread()
    800020ac:	ff010113          	addi	sp,sp,-16
    800020b0:	00813423          	sd	s0,8(sp)
    800020b4:	01010413          	addi	s0,sp,16
{
}
    800020b8:	00813403          	ld	s0,8(sp)
    800020bc:	01010113          	addi	sp,sp,16
    800020c0:	00008067          	ret

00000000800020c4 <_ZN6Thread7wrapperEPv>:

void Thread::wrapper(void* arg)
{
    800020c4:	ff010113          	addi	sp,sp,-16
    800020c8:	00113423          	sd	ra,8(sp)
    800020cc:	00813023          	sd	s0,0(sp)
    800020d0:	01010413          	addi	s0,sp,16
    Thread* thread = (Thread*)arg;
    if (thread->body)
    800020d4:	01053783          	ld	a5,16(a0)
    800020d8:	00078e63          	beqz	a5,800020f4 <_ZN6Thread7wrapperEPv+0x30>
    {
        thread->body(thread->arg);
    800020dc:	01853503          	ld	a0,24(a0)
    800020e0:	000780e7          	jalr	a5
    }
    else
    {
        thread->run();
    }
}
    800020e4:	00813083          	ld	ra,8(sp)
    800020e8:	00013403          	ld	s0,0(sp)
    800020ec:	01010113          	addi	sp,sp,16
    800020f0:	00008067          	ret
        thread->run();
    800020f4:	00053783          	ld	a5,0(a0)
    800020f8:	0107b783          	ld	a5,16(a5)
    800020fc:	000780e7          	jalr	a5
}
    80002100:	fe5ff06f          	j	800020e4 <_ZN6Thread7wrapperEPv+0x20>

0000000080002104 <_ZN9SemaphoreD1Ev>:
    myHandle(nullptr)
{
    sem_open(&myHandle, init);
}

Semaphore::~Semaphore()
    80002104:	0000a797          	auipc	a5,0xa
    80002108:	89478793          	addi	a5,a5,-1900 # 8000b998 <_ZTV9Semaphore+0x10>
    8000210c:	00f53023          	sd	a5,0(a0)
{
    if (myHandle) sem_close(myHandle);
    80002110:	00853503          	ld	a0,8(a0)
    80002114:	02050663          	beqz	a0,80002140 <_ZN9SemaphoreD1Ev+0x3c>
Semaphore::~Semaphore()
    80002118:	ff010113          	addi	sp,sp,-16
    8000211c:	00113423          	sd	ra,8(sp)
    80002120:	00813023          	sd	s0,0(sp)
    80002124:	01010413          	addi	s0,sp,16
    if (myHandle) sem_close(myHandle);
    80002128:	fffff097          	auipc	ra,0xfffff
    8000212c:	688080e7          	jalr	1672(ra) # 800017b0 <_Z9sem_closeP4_sem>
}
    80002130:	00813083          	ld	ra,8(sp)
    80002134:	00013403          	ld	s0,0(sp)
    80002138:	01010113          	addi	sp,sp,16
    8000213c:	00008067          	ret
    80002140:	00008067          	ret

0000000080002144 <_Znwm>:
{
    80002144:	ff010113          	addi	sp,sp,-16
    80002148:	00113423          	sd	ra,8(sp)
    8000214c:	00813023          	sd	s0,0(sp)
    80002150:	01010413          	addi	s0,sp,16
    return mem_alloc(size);
    80002154:	fffff097          	auipc	ra,0xfffff
    80002158:	4b0080e7          	jalr	1200(ra) # 80001604 <_Z9mem_allocm>
}
    8000215c:	00813083          	ld	ra,8(sp)
    80002160:	00013403          	ld	s0,0(sp)
    80002164:	01010113          	addi	sp,sp,16
    80002168:	00008067          	ret

000000008000216c <_ZdlPv>:
{
    8000216c:	ff010113          	addi	sp,sp,-16
    80002170:	00113423          	sd	ra,8(sp)
    80002174:	00813023          	sd	s0,0(sp)
    80002178:	01010413          	addi	s0,sp,16
    mem_free(ptr);
    8000217c:	fffff097          	auipc	ra,0xfffff
    80002180:	4bc080e7          	jalr	1212(ra) # 80001638 <_Z8mem_freePv>
}
    80002184:	00813083          	ld	ra,8(sp)
    80002188:	00013403          	ld	s0,0(sp)
    8000218c:	01010113          	addi	sp,sp,16
    80002190:	00008067          	ret

0000000080002194 <_ZN6ThreadD0Ev>:
Thread::~Thread()
    80002194:	ff010113          	addi	sp,sp,-16
    80002198:	00113423          	sd	ra,8(sp)
    8000219c:	00813023          	sd	s0,0(sp)
    800021a0:	01010413          	addi	s0,sp,16
}
    800021a4:	00000097          	auipc	ra,0x0
    800021a8:	fc8080e7          	jalr	-56(ra) # 8000216c <_ZdlPv>
    800021ac:	00813083          	ld	ra,8(sp)
    800021b0:	00013403          	ld	s0,0(sp)
    800021b4:	01010113          	addi	sp,sp,16
    800021b8:	00008067          	ret

00000000800021bc <_ZN9SemaphoreD0Ev>:
Semaphore::~Semaphore()
    800021bc:	fe010113          	addi	sp,sp,-32
    800021c0:	00113c23          	sd	ra,24(sp)
    800021c4:	00813823          	sd	s0,16(sp)
    800021c8:	00913423          	sd	s1,8(sp)
    800021cc:	02010413          	addi	s0,sp,32
    800021d0:	00050493          	mv	s1,a0
}
    800021d4:	00000097          	auipc	ra,0x0
    800021d8:	f30080e7          	jalr	-208(ra) # 80002104 <_ZN9SemaphoreD1Ev>
    800021dc:	00048513          	mv	a0,s1
    800021e0:	00000097          	auipc	ra,0x0
    800021e4:	f8c080e7          	jalr	-116(ra) # 8000216c <_ZdlPv>
    800021e8:	01813083          	ld	ra,24(sp)
    800021ec:	01013403          	ld	s0,16(sp)
    800021f0:	00813483          	ld	s1,8(sp)
    800021f4:	02010113          	addi	sp,sp,32
    800021f8:	00008067          	ret

00000000800021fc <_ZN7Console4getcEv>:
{
    800021fc:	ff010113          	addi	sp,sp,-16
    80002200:	00113423          	sd	ra,8(sp)
    80002204:	00813023          	sd	s0,0(sp)
    80002208:	01010413          	addi	s0,sp,16
    return ::getc();
    8000220c:	fffff097          	auipc	ra,0xfffff
    80002210:	72c080e7          	jalr	1836(ra) # 80001938 <_Z4getcv>
}
    80002214:	00813083          	ld	ra,8(sp)
    80002218:	00013403          	ld	s0,0(sp)
    8000221c:	01010113          	addi	sp,sp,16
    80002220:	00008067          	ret

0000000080002224 <_ZN7Console4putcEc>:
{
    80002224:	ff010113          	addi	sp,sp,-16
    80002228:	00113423          	sd	ra,8(sp)
    8000222c:	00813023          	sd	s0,0(sp)
    80002230:	01010413          	addi	s0,sp,16
    ::putc(c);
    80002234:	fffff097          	auipc	ra,0xfffff
    80002238:	6e0080e7          	jalr	1760(ra) # 80001914 <_Z4putcc>
}
    8000223c:	00813083          	ld	ra,8(sp)
    80002240:	00013403          	ld	s0,0(sp)
    80002244:	01010113          	addi	sp,sp,16
    80002248:	00008067          	ret

000000008000224c <_ZN6ThreadC1EPFvPvES0_>:
Thread::Thread(void (*body)(void*), void* arg) :
    8000224c:	ff010113          	addi	sp,sp,-16
    80002250:	00813423          	sd	s0,8(sp)
    80002254:	01010413          	addi	s0,sp,16
    arg(arg)
    80002258:	00009797          	auipc	a5,0x9
    8000225c:	71878793          	addi	a5,a5,1816 # 8000b970 <_ZTV6Thread+0x10>
    80002260:	00f53023          	sd	a5,0(a0)
    80002264:	00053423          	sd	zero,8(a0)
    80002268:	00b53823          	sd	a1,16(a0)
    8000226c:	00c53c23          	sd	a2,24(a0)
{}
    80002270:	00813403          	ld	s0,8(sp)
    80002274:	01010113          	addi	sp,sp,16
    80002278:	00008067          	ret

000000008000227c <_ZN6ThreadC1Ev>:
Thread::Thread() :
    8000227c:	ff010113          	addi	sp,sp,-16
    80002280:	00813423          	sd	s0,8(sp)
    80002284:	01010413          	addi	s0,sp,16
    arg(nullptr)
    80002288:	00009797          	auipc	a5,0x9
    8000228c:	6e878793          	addi	a5,a5,1768 # 8000b970 <_ZTV6Thread+0x10>
    80002290:	00f53023          	sd	a5,0(a0)
    80002294:	00053423          	sd	zero,8(a0)
    80002298:	00053823          	sd	zero,16(a0)
    8000229c:	00053c23          	sd	zero,24(a0)
{}
    800022a0:	00813403          	ld	s0,8(sp)
    800022a4:	01010113          	addi	sp,sp,16
    800022a8:	00008067          	ret

00000000800022ac <_ZN6Thread5startEv>:
    if (myHandle != nullptr) return -1;
    800022ac:	00853783          	ld	a5,8(a0)
    800022b0:	02079e63          	bnez	a5,800022ec <_ZN6Thread5startEv+0x40>
{
    800022b4:	ff010113          	addi	sp,sp,-16
    800022b8:	00113423          	sd	ra,8(sp)
    800022bc:	00813023          	sd	s0,0(sp)
    800022c0:	01010413          	addi	s0,sp,16
    return thread_create(&myHandle, wrapper, this);
    800022c4:	00050613          	mv	a2,a0
    800022c8:	00000597          	auipc	a1,0x0
    800022cc:	dfc58593          	addi	a1,a1,-516 # 800020c4 <_ZN6Thread7wrapperEPv>
    800022d0:	00850513          	addi	a0,a0,8
    800022d4:	fffff097          	auipc	ra,0xfffff
    800022d8:	398080e7          	jalr	920(ra) # 8000166c <_Z13thread_createPP7_threadPFvPvES2_>
}
    800022dc:	00813083          	ld	ra,8(sp)
    800022e0:	00013403          	ld	s0,0(sp)
    800022e4:	01010113          	addi	sp,sp,16
    800022e8:	00008067          	ret
    if (myHandle != nullptr) return -1;
    800022ec:	fff00513          	li	a0,-1
}
    800022f0:	00008067          	ret

00000000800022f4 <_ZN6Thread8dispatchEv>:
{
    800022f4:	ff010113          	addi	sp,sp,-16
    800022f8:	00113423          	sd	ra,8(sp)
    800022fc:	00813023          	sd	s0,0(sp)
    80002300:	01010413          	addi	s0,sp,16
    thread_dispatch();
    80002304:	fffff097          	auipc	ra,0xfffff
    80002308:	420080e7          	jalr	1056(ra) # 80001724 <_Z15thread_dispatchv>
}
    8000230c:	00813083          	ld	ra,8(sp)
    80002310:	00013403          	ld	s0,0(sp)
    80002314:	01010113          	addi	sp,sp,16
    80002318:	00008067          	ret

000000008000231c <_ZN6Thread5sleepEm>:
{
    8000231c:	ff010113          	addi	sp,sp,-16
    80002320:	00113423          	sd	ra,8(sp)
    80002324:	00813023          	sd	s0,0(sp)
    80002328:	01010413          	addi	s0,sp,16
    return time_sleep(time);
    8000232c:	fffff097          	auipc	ra,0xfffff
    80002330:	5c0080e7          	jalr	1472(ra) # 800018ec <_Z10time_sleepm>
}
    80002334:	00813083          	ld	ra,8(sp)
    80002338:	00013403          	ld	s0,0(sp)
    8000233c:	01010113          	addi	sp,sp,16
    80002340:	00008067          	ret

0000000080002344 <_ZN14PeriodicThread15periodicWrapperEPv>:
    period(period)
{
}

void PeriodicThread::periodicWrapper(void* arg)
{
    80002344:	fe010113          	addi	sp,sp,-32
    80002348:	00113c23          	sd	ra,24(sp)
    8000234c:	00813823          	sd	s0,16(sp)
    80002350:	00913423          	sd	s1,8(sp)
    80002354:	02010413          	addi	s0,sp,32
    80002358:	00050493          	mv	s1,a0
    PeriodicThread* thread = (PeriodicThread*)arg;
    while (thread->period != 0)
    8000235c:	0204b783          	ld	a5,32(s1)
    80002360:	02078463          	beqz	a5,80002388 <_ZN14PeriodicThread15periodicWrapperEPv+0x44>
    {
        thread->periodicActivation();
    80002364:	0004b783          	ld	a5,0(s1)
    80002368:	0187b783          	ld	a5,24(a5)
    8000236c:	00048513          	mv	a0,s1
    80002370:	000780e7          	jalr	a5

        if (thread->period != 0)
    80002374:	0204b503          	ld	a0,32(s1)
    80002378:	fe0502e3          	beqz	a0,8000235c <_ZN14PeriodicThread15periodicWrapperEPv+0x18>
        {
            thread->sleep(thread->period);
    8000237c:	00000097          	auipc	ra,0x0
    80002380:	fa0080e7          	jalr	-96(ra) # 8000231c <_ZN6Thread5sleepEm>
    80002384:	fd9ff06f          	j	8000235c <_ZN14PeriodicThread15periodicWrapperEPv+0x18>
        }
    }
}
    80002388:	01813083          	ld	ra,24(sp)
    8000238c:	01013403          	ld	s0,16(sp)
    80002390:	00813483          	ld	s1,8(sp)
    80002394:	02010113          	addi	sp,sp,32
    80002398:	00008067          	ret

000000008000239c <_ZN9SemaphoreC1Ej>:
Semaphore::Semaphore(unsigned init) :
    8000239c:	ff010113          	addi	sp,sp,-16
    800023a0:	00113423          	sd	ra,8(sp)
    800023a4:	00813023          	sd	s0,0(sp)
    800023a8:	01010413          	addi	s0,sp,16
    myHandle(nullptr)
    800023ac:	00009797          	auipc	a5,0x9
    800023b0:	5ec78793          	addi	a5,a5,1516 # 8000b998 <_ZTV9Semaphore+0x10>
    800023b4:	00f53023          	sd	a5,0(a0)
    800023b8:	00053423          	sd	zero,8(a0)
    sem_open(&myHandle, init);
    800023bc:	00850513          	addi	a0,a0,8
    800023c0:	fffff097          	auipc	ra,0xfffff
    800023c4:	3a8080e7          	jalr	936(ra) # 80001768 <_Z8sem_openPP4_semj>
}
    800023c8:	00813083          	ld	ra,8(sp)
    800023cc:	00013403          	ld	s0,0(sp)
    800023d0:	01010113          	addi	sp,sp,16
    800023d4:	00008067          	ret

00000000800023d8 <_ZN9Semaphore4waitEv>:
{
    800023d8:	ff010113          	addi	sp,sp,-16
    800023dc:	00113423          	sd	ra,8(sp)
    800023e0:	00813023          	sd	s0,0(sp)
    800023e4:	01010413          	addi	s0,sp,16
    return sem_wait(myHandle);
    800023e8:	00853503          	ld	a0,8(a0)
    800023ec:	fffff097          	auipc	ra,0xfffff
    800023f0:	3f8080e7          	jalr	1016(ra) # 800017e4 <_Z8sem_waitP4_sem>
}
    800023f4:	00813083          	ld	ra,8(sp)
    800023f8:	00013403          	ld	s0,0(sp)
    800023fc:	01010113          	addi	sp,sp,16
    80002400:	00008067          	ret

0000000080002404 <_ZN9Semaphore6signalEv>:
{
    80002404:	ff010113          	addi	sp,sp,-16
    80002408:	00113423          	sd	ra,8(sp)
    8000240c:	00813023          	sd	s0,0(sp)
    80002410:	01010413          	addi	s0,sp,16
    return sem_signal(myHandle);
    80002414:	00853503          	ld	a0,8(a0)
    80002418:	fffff097          	auipc	ra,0xfffff
    8000241c:	400080e7          	jalr	1024(ra) # 80001818 <_Z10sem_signalP4_sem>
}
    80002420:	00813083          	ld	ra,8(sp)
    80002424:	00013403          	ld	s0,0(sp)
    80002428:	01010113          	addi	sp,sp,16
    8000242c:	00008067          	ret

0000000080002430 <_ZN14PeriodicThreadC1Em>:
PeriodicThread::PeriodicThread(time_t period) :
    80002430:	fe010113          	addi	sp,sp,-32
    80002434:	00113c23          	sd	ra,24(sp)
    80002438:	00813823          	sd	s0,16(sp)
    8000243c:	00913423          	sd	s1,8(sp)
    80002440:	01213023          	sd	s2,0(sp)
    80002444:	02010413          	addi	s0,sp,32
    80002448:	00050493          	mv	s1,a0
    8000244c:	00058913          	mv	s2,a1
    period(period)
    80002450:	00050613          	mv	a2,a0
    80002454:	00000597          	auipc	a1,0x0
    80002458:	ef058593          	addi	a1,a1,-272 # 80002344 <_ZN14PeriodicThread15periodicWrapperEPv>
    8000245c:	00000097          	auipc	ra,0x0
    80002460:	df0080e7          	jalr	-528(ra) # 8000224c <_ZN6ThreadC1EPFvPvES0_>
    80002464:	00009797          	auipc	a5,0x9
    80002468:	4dc78793          	addi	a5,a5,1244 # 8000b940 <_ZTV14PeriodicThread+0x10>
    8000246c:	00f4b023          	sd	a5,0(s1)
    80002470:	0324b023          	sd	s2,32(s1)
}
    80002474:	01813083          	ld	ra,24(sp)
    80002478:	01013403          	ld	s0,16(sp)
    8000247c:	00813483          	ld	s1,8(sp)
    80002480:	00013903          	ld	s2,0(sp)
    80002484:	02010113          	addi	sp,sp,32
    80002488:	00008067          	ret

000000008000248c <_ZN14PeriodicThread9terminateEv>:

void PeriodicThread::terminate()
{
    8000248c:	ff010113          	addi	sp,sp,-16
    80002490:	00813423          	sd	s0,8(sp)
    80002494:	01010413          	addi	s0,sp,16
    period = 0;
    80002498:	02053023          	sd	zero,32(a0)
}
    8000249c:	00813403          	ld	s0,8(sp)
    800024a0:	01010113          	addi	sp,sp,16
    800024a4:	00008067          	ret

00000000800024a8 <_ZN6Thread3runEv>:
    static void dispatch ();
    static int sleep (time_t);

protected:
    Thread ();
    virtual void run () {}
    800024a8:	ff010113          	addi	sp,sp,-16
    800024ac:	00813423          	sd	s0,8(sp)
    800024b0:	01010413          	addi	s0,sp,16
    800024b4:	00813403          	ld	s0,8(sp)
    800024b8:	01010113          	addi	sp,sp,16
    800024bc:	00008067          	ret

00000000800024c0 <_ZN14PeriodicThread18periodicActivationEv>:

public:
    void terminate ();
protected:
    PeriodicThread (time_t period);
    virtual void periodicActivation () {}
    800024c0:	ff010113          	addi	sp,sp,-16
    800024c4:	00813423          	sd	s0,8(sp)
    800024c8:	01010413          	addi	s0,sp,16
    800024cc:	00813403          	ld	s0,8(sp)
    800024d0:	01010113          	addi	sp,sp,16
    800024d4:	00008067          	ret

00000000800024d8 <_ZN14PeriodicThreadD1Ev>:
class PeriodicThread : public Thread {
    800024d8:	ff010113          	addi	sp,sp,-16
    800024dc:	00813423          	sd	s0,8(sp)
    800024e0:	01010413          	addi	s0,sp,16
    800024e4:	00009797          	auipc	a5,0x9
    800024e8:	45c78793          	addi	a5,a5,1116 # 8000b940 <_ZTV14PeriodicThread+0x10>
    800024ec:	00f53023          	sd	a5,0(a0)
    800024f0:	00813403          	ld	s0,8(sp)
    800024f4:	01010113          	addi	sp,sp,16
    800024f8:	00008067          	ret

00000000800024fc <_ZN14PeriodicThreadD0Ev>:
    800024fc:	ff010113          	addi	sp,sp,-16
    80002500:	00113423          	sd	ra,8(sp)
    80002504:	00813023          	sd	s0,0(sp)
    80002508:	01010413          	addi	s0,sp,16
    8000250c:	00009797          	auipc	a5,0x9
    80002510:	43478793          	addi	a5,a5,1076 # 8000b940 <_ZTV14PeriodicThread+0x10>
    80002514:	00f53023          	sd	a5,0(a0)
    80002518:	00000097          	auipc	ra,0x0
    8000251c:	c54080e7          	jalr	-940(ra) # 8000216c <_ZdlPv>
    80002520:	00813083          	ld	ra,8(sp)
    80002524:	00013403          	ld	s0,0(sp)
    80002528:	01010113          	addi	sp,sp,16
    8000252c:	00008067          	ret

0000000080002530 <_ZN10SleepQueueC1Ev>:
#include "../h/SleepQueue.hpp"
#include "../h/MemoryAllocator.hpp"
#include "../h/Scheduler.hpp"

SleepQueue::SleepQueue() : head(nullptr) {}
    80002530:	ff010113          	addi	sp,sp,-16
    80002534:	00813423          	sd	s0,8(sp)
    80002538:	01010413          	addi	s0,sp,16
    8000253c:	00053023          	sd	zero,0(a0)
    80002540:	00813403          	ld	s0,8(sp)
    80002544:	01010113          	addi	sp,sp,16
    80002548:	00008067          	ret

000000008000254c <_ZN10SleepQueue11getInstanceEv>:

SleepQueue& SleepQueue::getInstance()
{
    static SleepQueue instance;
    8000254c:	0000a797          	auipc	a5,0xa
    80002550:	91c7c783          	lbu	a5,-1764(a5) # 8000be68 <_ZGVZN10SleepQueue11getInstanceEvE8instance>
    80002554:	00078863          	beqz	a5,80002564 <_ZN10SleepQueue11getInstanceEv+0x18>
    return instance;
}
    80002558:	0000a517          	auipc	a0,0xa
    8000255c:	91850513          	addi	a0,a0,-1768 # 8000be70 <_ZZN10SleepQueue11getInstanceEvE8instance>
    80002560:	00008067          	ret
{
    80002564:	ff010113          	addi	sp,sp,-16
    80002568:	00113423          	sd	ra,8(sp)
    8000256c:	00813023          	sd	s0,0(sp)
    80002570:	01010413          	addi	s0,sp,16
    static SleepQueue instance;
    80002574:	0000a517          	auipc	a0,0xa
    80002578:	8fc50513          	addi	a0,a0,-1796 # 8000be70 <_ZZN10SleepQueue11getInstanceEvE8instance>
    8000257c:	00000097          	auipc	ra,0x0
    80002580:	fb4080e7          	jalr	-76(ra) # 80002530 <_ZN10SleepQueueC1Ev>
    80002584:	00100793          	li	a5,1
    80002588:	0000a717          	auipc	a4,0xa
    8000258c:	8ef70023          	sb	a5,-1824(a4) # 8000be68 <_ZGVZN10SleepQueue11getInstanceEvE8instance>
}
    80002590:	0000a517          	auipc	a0,0xa
    80002594:	8e050513          	addi	a0,a0,-1824 # 8000be70 <_ZZN10SleepQueue11getInstanceEvE8instance>
    80002598:	00813083          	ld	ra,8(sp)
    8000259c:	00013403          	ld	s0,0(sp)
    800025a0:	01010113          	addi	sp,sp,16
    800025a4:	00008067          	ret

00000000800025a8 <_ZN10SleepQueue12allocateNodeEP3TCBm>:

SleepQueue::SleepNode* SleepQueue::allocateNode(TCB* thread, time_t sleepTime)
{
    800025a8:	fe010113          	addi	sp,sp,-32
    800025ac:	00113c23          	sd	ra,24(sp)
    800025b0:	00813823          	sd	s0,16(sp)
    800025b4:	00913423          	sd	s1,8(sp)
    800025b8:	01213023          	sd	s2,0(sp)
    800025bc:	02010413          	addi	s0,sp,32
    800025c0:	00058913          	mv	s2,a1
    800025c4:	00060493          	mv	s1,a2
    size_t blocks = (sizeof(SleepNode) + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;

    SleepNode* node = (SleepNode*)MemoryAllocator::getInstance().mem_alloc(blocks);
    800025c8:	00000097          	auipc	ra,0x0
    800025cc:	6c8080e7          	jalr	1736(ra) # 80002c90 <_ZN15MemoryAllocator11getInstanceEv>
    800025d0:	00100593          	li	a1,1
    800025d4:	00000097          	auipc	ra,0x0
    800025d8:	718080e7          	jalr	1816(ra) # 80002cec <_ZN15MemoryAllocator9mem_allocEm>
    if (node == nullptr) return nullptr;
    800025dc:	00050863          	beqz	a0,800025ec <_ZN10SleepQueue12allocateNodeEP3TCBm+0x44>

    node->thread = thread;
    800025e0:	01253023          	sd	s2,0(a0)
    node->next = nullptr;
    800025e4:	00053823          	sd	zero,16(a0)
    node->relRemaining = sleepTime;
    800025e8:	00953423          	sd	s1,8(a0)

    return node;
}
    800025ec:	01813083          	ld	ra,24(sp)
    800025f0:	01013403          	ld	s0,16(sp)
    800025f4:	00813483          	ld	s1,8(sp)
    800025f8:	00013903          	ld	s2,0(sp)
    800025fc:	02010113          	addi	sp,sp,32
    80002600:	00008067          	ret

0000000080002604 <_ZN10SleepQueue3putEP3TCBm>:

int SleepQueue::put(TCB* thread, time_t sleepTime)
{
    if (thread == nullptr || sleepTime <= 0) return -1;
    80002604:	0c058463          	beqz	a1,800026cc <_ZN10SleepQueue3putEP3TCBm+0xc8>
{
    80002608:	fc010113          	addi	sp,sp,-64
    8000260c:	02113c23          	sd	ra,56(sp)
    80002610:	02813823          	sd	s0,48(sp)
    80002614:	02913423          	sd	s1,40(sp)
    80002618:	03213023          	sd	s2,32(sp)
    8000261c:	01313c23          	sd	s3,24(sp)
    80002620:	01413823          	sd	s4,16(sp)
    80002624:	01513423          	sd	s5,8(sp)
    80002628:	04010413          	addi	s0,sp,64
    8000262c:	00050a93          	mv	s5,a0
    80002630:	00058a13          	mv	s4,a1
    80002634:	00060913          	mv	s2,a2
    if (thread == nullptr || sleepTime <= 0) return -1;
    80002638:	08060e63          	beqz	a2,800026d4 <_ZN10SleepQueue3putEP3TCBm+0xd0>

    SleepNode* current = head, *prev = nullptr;
    8000263c:	00053483          	ld	s1,0(a0)
    80002640:	00000993          	li	s3,0
    time_t remaining = sleepTime;
    while (current != nullptr && remaining > current->relRemaining)
    80002644:	00048e63          	beqz	s1,80002660 <_ZN10SleepQueue3putEP3TCBm+0x5c>
    80002648:	0084b783          	ld	a5,8(s1)
    8000264c:	0127fa63          	bgeu	a5,s2,80002660 <_ZN10SleepQueue3putEP3TCBm+0x5c>
    {
        remaining -= current->relRemaining;
    80002650:	40f90933          	sub	s2,s2,a5
        prev = current;
    80002654:	00048993          	mv	s3,s1
        current = current->next;
    80002658:	0104b483          	ld	s1,16(s1)
    while (current != nullptr && remaining > current->relRemaining)
    8000265c:	fe9ff06f          	j	80002644 <_ZN10SleepQueue3putEP3TCBm+0x40>
    }

    SleepNode* node = allocateNode(thread, remaining);
    80002660:	00090613          	mv	a2,s2
    80002664:	000a0593          	mv	a1,s4
    80002668:	000a8513          	mv	a0,s5
    8000266c:	00000097          	auipc	ra,0x0
    80002670:	f3c080e7          	jalr	-196(ra) # 800025a8 <_ZN10SleepQueue12allocateNodeEP3TCBm>

    if (node == nullptr) return -1;
    80002674:	06050463          	beqz	a0,800026dc <_ZN10SleepQueue3putEP3TCBm+0xd8>

    node->next = current;
    80002678:	00953823          	sd	s1,16(a0)

    if (prev == nullptr) head = node;
    8000267c:	04098463          	beqz	s3,800026c4 <_ZN10SleepQueue3putEP3TCBm+0xc0>
    else prev->next = node;
    80002680:	00a9b823          	sd	a0,16(s3)

    if (current != nullptr) current->relRemaining -= remaining;
    80002684:	00048863          	beqz	s1,80002694 <_ZN10SleepQueue3putEP3TCBm+0x90>
    80002688:	0084b603          	ld	a2,8(s1)
    8000268c:	41260933          	sub	s2,a2,s2
    80002690:	0124b423          	sd	s2,8(s1)
        blocked = block;
    80002694:	00100793          	li	a5,1
    80002698:	06fa0923          	sb	a5,114(s4)

    thread->setBlocked(true);

    return 0;
    8000269c:	00000513          	li	a0,0
}
    800026a0:	03813083          	ld	ra,56(sp)
    800026a4:	03013403          	ld	s0,48(sp)
    800026a8:	02813483          	ld	s1,40(sp)
    800026ac:	02013903          	ld	s2,32(sp)
    800026b0:	01813983          	ld	s3,24(sp)
    800026b4:	01013a03          	ld	s4,16(sp)
    800026b8:	00813a83          	ld	s5,8(sp)
    800026bc:	04010113          	addi	sp,sp,64
    800026c0:	00008067          	ret
    if (prev == nullptr) head = node;
    800026c4:	00aab023          	sd	a0,0(s5)
    800026c8:	fbdff06f          	j	80002684 <_ZN10SleepQueue3putEP3TCBm+0x80>
    if (thread == nullptr || sleepTime <= 0) return -1;
    800026cc:	fff00513          	li	a0,-1
}
    800026d0:	00008067          	ret
    if (thread == nullptr || sleepTime <= 0) return -1;
    800026d4:	fff00513          	li	a0,-1
    800026d8:	fc9ff06f          	j	800026a0 <_ZN10SleepQueue3putEP3TCBm+0x9c>
    if (node == nullptr) return -1;
    800026dc:	fff00513          	li	a0,-1
    800026e0:	fc1ff06f          	j	800026a0 <_ZN10SleepQueue3putEP3TCBm+0x9c>

00000000800026e4 <_ZN10SleepQueue4tickEv>:

void SleepQueue::tick()
{
    if (head == nullptr) return;
    800026e4:	00053783          	ld	a5,0(a0)
    800026e8:	08078e63          	beqz	a5,80002784 <_ZN10SleepQueue4tickEv+0xa0>
{
    800026ec:	fd010113          	addi	sp,sp,-48
    800026f0:	02113423          	sd	ra,40(sp)
    800026f4:	02813023          	sd	s0,32(sp)
    800026f8:	00913c23          	sd	s1,24(sp)
    800026fc:	01213823          	sd	s2,16(sp)
    80002700:	01313423          	sd	s3,8(sp)
    80002704:	03010413          	addi	s0,sp,48
    80002708:	00050993          	mv	s3,a0

    if (head->relRemaining > 0) head->relRemaining --;
    8000270c:	0087b703          	ld	a4,8(a5)
    80002710:	00070663          	beqz	a4,8000271c <_ZN10SleepQueue4tickEv+0x38>
    80002714:	fff70713          	addi	a4,a4,-1
    80002718:	00e7b423          	sd	a4,8(a5)

    while (head != nullptr && head->relRemaining == 0)
    8000271c:	0009b483          	ld	s1,0(s3)
    80002720:	04048463          	beqz	s1,80002768 <_ZN10SleepQueue4tickEv+0x84>
    80002724:	0084b783          	ld	a5,8(s1)
    80002728:	04079063          	bnez	a5,80002768 <_ZN10SleepQueue4tickEv+0x84>
    {
        SleepNode* current = head;
        head = head->next;
    8000272c:	0104b783          	ld	a5,16(s1)
    80002730:	00f9b023          	sd	a5,0(s3)

        TCB* unblockedThread = current->thread;
    80002734:	0004b903          	ld	s2,0(s1)
    80002738:	06090923          	sb	zero,114(s2)
        unblockedThread->setBlocked(false);
        Scheduler::getInstance().put(unblockedThread);
    8000273c:	fffff097          	auipc	ra,0xfffff
    80002740:	600080e7          	jalr	1536(ra) # 80001d3c <_ZN9Scheduler11getInstanceEv>
    80002744:	00090593          	mv	a1,s2
    80002748:	fffff097          	auipc	ra,0xfffff
    8000274c:	650080e7          	jalr	1616(ra) # 80001d98 <_ZN9Scheduler3putEP3TCB>

        MemoryAllocator::getInstance().mem_free(current);
    80002750:	00000097          	auipc	ra,0x0
    80002754:	540080e7          	jalr	1344(ra) # 80002c90 <_ZN15MemoryAllocator11getInstanceEv>
    80002758:	00048593          	mv	a1,s1
    8000275c:	00000097          	auipc	ra,0x0
    80002760:	63c080e7          	jalr	1596(ra) # 80002d98 <_ZN15MemoryAllocator8mem_freeEPv>
    while (head != nullptr && head->relRemaining == 0)
    80002764:	fb9ff06f          	j	8000271c <_ZN10SleepQueue4tickEv+0x38>
    }
}
    80002768:	02813083          	ld	ra,40(sp)
    8000276c:	02013403          	ld	s0,32(sp)
    80002770:	01813483          	ld	s1,24(sp)
    80002774:	01013903          	ld	s2,16(sp)
    80002778:	00813983          	ld	s3,8(sp)
    8000277c:	03010113          	addi	sp,sp,48
    80002780:	00008067          	ret
    80002784:	00008067          	ret

0000000080002788 <_ZN3TCB8idleBodyEPv>:
    context.s10 = 0;
    context.s11 = 0;
}

void TCB::idleBody(void*)
{
    80002788:	ff010113          	addi	sp,sp,-16
    8000278c:	00813423          	sd	s0,8(sp)
    80002790:	01010413          	addi	s0,sp,16
    while (true)
    80002794:	0000006f          	j	80002794 <_ZN3TCB8idleBodyEPv+0xc>

0000000080002798 <_ZN3TCBC1Ev>:
TCB::TCB() :
    80002798:	ff010113          	addi	sp,sp,-16
    8000279c:	00813423          	sd	s0,8(sp)
    800027a0:	01010413          	addi	s0,sp,16
    timeSlice(DEFAULT_TIME_SLICE)
    800027a4:	00053023          	sd	zero,0(a0)
    800027a8:	00053423          	sd	zero,8(a0)
    800027ac:	00053823          	sd	zero,16(a0)
    800027b0:	00053c23          	sd	zero,24(a0)
    800027b4:	02053023          	sd	zero,32(a0)
    800027b8:	02053423          	sd	zero,40(a0)
    800027bc:	02053823          	sd	zero,48(a0)
    800027c0:	02053c23          	sd	zero,56(a0)
    800027c4:	04053023          	sd	zero,64(a0)
    800027c8:	04053423          	sd	zero,72(a0)
    800027cc:	04053823          	sd	zero,80(a0)
    800027d0:	04053c23          	sd	zero,88(a0)
    800027d4:	06053023          	sd	zero,96(a0)
    800027d8:	06053423          	sd	zero,104(a0)
    800027dc:	06050823          	sb	zero,112(a0)
    800027e0:	060508a3          	sb	zero,113(a0)
    800027e4:	06050923          	sb	zero,114(a0)
    800027e8:	060509a3          	sb	zero,115(a0)
    800027ec:	06053c23          	sd	zero,120(a0)
    800027f0:	08053023          	sd	zero,128(a0)
    800027f4:	08053423          	sd	zero,136(a0)
    800027f8:	00200793          	li	a5,2
    800027fc:	08f53823          	sd	a5,144(a0)
}
    80002800:	00813403          	ld	s0,8(sp)
    80002804:	01010113          	addi	sp,sp,16
    80002808:	00008067          	ret

000000008000280c <_ZN3TCBC1EPFvPvES0_Pmb>:
TCB::TCB(Body body, void* arg, unsigned long* stack, bool kernelThread) :
    8000280c:	ff010113          	addi	sp,sp,-16
    80002810:	00813423          	sd	s0,8(sp)
    80002814:	01010413          	addi	s0,sp,16
    timeSlice(DEFAULT_TIME_SLICE)
    80002818:	06e50823          	sb	a4,112(a0)
    8000281c:	060508a3          	sb	zero,113(a0)
    80002820:	06050923          	sb	zero,114(a0)
    80002824:	060509a3          	sb	zero,115(a0)
    80002828:	06b53c23          	sd	a1,120(a0)
    8000282c:	08c53023          	sd	a2,128(a0)
    80002830:	08d53423          	sd	a3,136(a0)
    80002834:	00200793          	li	a5,2
    80002838:	08f53823          	sd	a5,144(a0)
    context.ra = (unsigned long)&TCB::threadWrapper;
    8000283c:	00000797          	auipc	a5,0x0
    80002840:	08078793          	addi	a5,a5,128 # 800028bc <_ZN3TCB13threadWrapperEv>
    80002844:	00f53023          	sd	a5,0(a0)
    context.sp = (unsigned long)stack & ~0xFUL;
    80002848:	ff06f693          	andi	a3,a3,-16
    8000284c:	00d53423          	sd	a3,8(a0)
    context.s0 = 0;
    80002850:	00053823          	sd	zero,16(a0)
    context.s1 = 0;
    80002854:	00053c23          	sd	zero,24(a0)
    context.s2 = 0;
    80002858:	02053023          	sd	zero,32(a0)
    context.s3 = 0;
    8000285c:	02053423          	sd	zero,40(a0)
    context.s4 = 0;
    80002860:	02053823          	sd	zero,48(a0)
    context.s5 = 0;
    80002864:	02053c23          	sd	zero,56(a0)
    context.s6 = 0;
    80002868:	04053023          	sd	zero,64(a0)
    context.s7 = 0;
    8000286c:	04053423          	sd	zero,72(a0)
    context.s8 = 0;
    80002870:	04053823          	sd	zero,80(a0)
    context.s9 = 0;
    80002874:	04053c23          	sd	zero,88(a0)
    context.s10 = 0;
    80002878:	06053023          	sd	zero,96(a0)
    context.s11 = 0;
    8000287c:	06053423          	sd	zero,104(a0)
}
    80002880:	00813403          	ld	s0,8(sp)
    80002884:	01010113          	addi	sp,sp,16
    80002888:	00008067          	ret

000000008000288c <_ZN3TCB10popSppSpieEv>:

    return 0;
}

void TCB::popSppSpie()
{
    8000288c:	ff010113          	addi	sp,sp,-16
    80002890:	00813423          	sd	s0,8(sp)
    80002894:	01010413          	addi	s0,sp,16
    asm volatile ("csrw sepc, ra");
    80002898:	14109073          	csrw	sepc,ra

    constexpr unsigned long SSTATUS_SPP = 1UL << 8;
    constexpr unsigned long SSTATUS_SPIE = 1UL << 5;

    asm volatile("csrc sstatus, %0" : : "r"(SSTATUS_SPP));
    8000289c:	10000793          	li	a5,256
    800028a0:	1007b073          	csrc	sstatus,a5
    asm volatile("csrs sstatus, %0" : : "r"(SSTATUS_SPIE));
    800028a4:	02000793          	li	a5,32
    800028a8:	1007a073          	csrs	sstatus,a5

    asm volatile("sret");
    800028ac:	10200073          	sret
}
    800028b0:	00813403          	ld	s0,8(sp)
    800028b4:	01010113          	addi	sp,sp,16
    800028b8:	00008067          	ret

00000000800028bc <_ZN3TCB13threadWrapperEv>:

void TCB::threadWrapper()
{
    800028bc:	ff010113          	addi	sp,sp,-16
    800028c0:	00113423          	sd	ra,8(sp)
    800028c4:	00813023          	sd	s0,0(sp)
    800028c8:	01010413          	addi	s0,sp,16
    if (!TCB::running->isKernelThread()) popSppSpie();
    800028cc:	00009797          	auipc	a5,0x9
    800028d0:	5ac7b783          	ld	a5,1452(a5) # 8000be78 <_ZN3TCB7runningE>
        return timeSlice;
    }

    bool isKernelThread() const
    {
        return kernelThread;
    800028d4:	0707c783          	lbu	a5,112(a5)
    800028d8:	02078663          	beqz	a5,80002904 <_ZN3TCB13threadWrapperEv+0x48>
    else
    {
        constexpr unsigned long SSTATUS_SIE = 1UL << 1;
        asm volatile("csrs sstatus, %0" : : "r"(SSTATUS_SIE));
    800028dc:	00200793          	li	a5,2
    800028e0:	1007a073          	csrs	sstatus,a5
    }

    running->body(running->arg);
    800028e4:	00009797          	auipc	a5,0x9
    800028e8:	5947b783          	ld	a5,1428(a5) # 8000be78 <_ZN3TCB7runningE>
    800028ec:	0787b703          	ld	a4,120(a5)
    800028f0:	0807b503          	ld	a0,128(a5)
    800028f4:	000700e7          	jalr	a4
    thread_exit();
    800028f8:	fffff097          	auipc	ra,0xfffff
    800028fc:	e4c080e7          	jalr	-436(ra) # 80001744 <_Z11thread_exitv>

    while (true) {}
    80002900:	0000006f          	j	80002900 <_ZN3TCB13threadWrapperEv+0x44>
    if (!TCB::running->isKernelThread()) popSppSpie();
    80002904:	00000097          	auipc	ra,0x0
    80002908:	f88080e7          	jalr	-120(ra) # 8000288c <_ZN3TCB10popSppSpieEv>
    8000290c:	fd9ff06f          	j	800028e4 <_ZN3TCB13threadWrapperEv+0x28>

0000000080002910 <_ZN3TCB8dispatchEv>:
}

void TCB::dispatch()
{
    80002910:	fe010113          	addi	sp,sp,-32
    80002914:	00113c23          	sd	ra,24(sp)
    80002918:	00813823          	sd	s0,16(sp)
    8000291c:	00913423          	sd	s1,8(sp)
    80002920:	02010413          	addi	s0,sp,32
    TCB* old = running;
    80002924:	00009797          	auipc	a5,0x9
    80002928:	55478793          	addi	a5,a5,1364 # 8000be78 <_ZN3TCB7runningE>
    8000292c:	0007b483          	ld	s1,0(a5)

    if (old != idleThread && !old->isFinished() && !old->isBlocked())
    80002930:	0087b783          	ld	a5,8(a5)
    80002934:	00978a63          	beq	a5,s1,80002948 <_ZN3TCB8dispatchEv+0x38>
        return finished;
    80002938:	0714c783          	lbu	a5,113(s1)
    8000293c:	00079663          	bnez	a5,80002948 <_ZN3TCB8dispatchEv+0x38>
        return blocked;
    80002940:	0724c783          	lbu	a5,114(s1)
    80002944:	04078663          	beqz	a5,80002990 <_ZN3TCB8dispatchEv+0x80>
    {
        Scheduler::getInstance().put(old);
    }
    TCB* nextThread = Scheduler::getInstance().get();
    80002948:	fffff097          	auipc	ra,0xfffff
    8000294c:	3f4080e7          	jalr	1012(ra) # 80001d3c <_ZN9Scheduler11getInstanceEv>
    80002950:	fffff097          	auipc	ra,0xfffff
    80002954:	4c0080e7          	jalr	1216(ra) # 80001e10 <_ZN9Scheduler3getEv>
    80002958:	00050593          	mv	a1,a0

    if (!nextThread) nextThread = idleThread;
    8000295c:	04050663          	beqz	a0,800029a8 <_ZN3TCB8dispatchEv+0x98>
    if (nextThread == nullptr || nextThread == old) return;
    80002960:	00058e63          	beqz	a1,8000297c <_ZN3TCB8dispatchEv+0x6c>
    80002964:	00958c63          	beq	a1,s1,8000297c <_ZN3TCB8dispatchEv+0x6c>

    running = nextThread;
    80002968:	00009797          	auipc	a5,0x9
    8000296c:	50b7b823          	sd	a1,1296(a5) # 8000be78 <_ZN3TCB7runningE>

    contextSwitch(old->getContext(), running->getContext());
    80002970:	00048513          	mv	a0,s1
    80002974:	ffffe097          	auipc	ra,0xffffe
    80002978:	790080e7          	jalr	1936(ra) # 80001104 <contextSwitch>
}
    8000297c:	01813083          	ld	ra,24(sp)
    80002980:	01013403          	ld	s0,16(sp)
    80002984:	00813483          	ld	s1,8(sp)
    80002988:	02010113          	addi	sp,sp,32
    8000298c:	00008067          	ret
        Scheduler::getInstance().put(old);
    80002990:	fffff097          	auipc	ra,0xfffff
    80002994:	3ac080e7          	jalr	940(ra) # 80001d3c <_ZN9Scheduler11getInstanceEv>
    80002998:	00048593          	mv	a1,s1
    8000299c:	fffff097          	auipc	ra,0xfffff
    800029a0:	3fc080e7          	jalr	1020(ra) # 80001d98 <_ZN9Scheduler3putEP3TCB>
    800029a4:	fa5ff06f          	j	80002948 <_ZN3TCB8dispatchEv+0x38>
    if (!nextThread) nextThread = idleThread;
    800029a8:	00009597          	auipc	a1,0x9
    800029ac:	4d85b583          	ld	a1,1240(a1) # 8000be80 <_ZN3TCB10idleThreadE>
    800029b0:	fb1ff06f          	j	80002960 <_ZN3TCB8dispatchEv+0x50>

00000000800029b4 <_ZN3TCBnwEm>:

void* TCB::operator new(size_t size)
{
    800029b4:	fe010113          	addi	sp,sp,-32
    800029b8:	00113c23          	sd	ra,24(sp)
    800029bc:	00813823          	sd	s0,16(sp)
    800029c0:	00913423          	sd	s1,8(sp)
    800029c4:	02010413          	addi	s0,sp,32
    size_t blocks = (size + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;
    800029c8:	03f50493          	addi	s1,a0,63
    800029cc:	0064d493          	srli	s1,s1,0x6

    return MemoryAllocator::getInstance().mem_alloc(blocks);
    800029d0:	00000097          	auipc	ra,0x0
    800029d4:	2c0080e7          	jalr	704(ra) # 80002c90 <_ZN15MemoryAllocator11getInstanceEv>
    800029d8:	00048593          	mv	a1,s1
    800029dc:	00000097          	auipc	ra,0x0
    800029e0:	310080e7          	jalr	784(ra) # 80002cec <_ZN15MemoryAllocator9mem_allocEm>
}
    800029e4:	01813083          	ld	ra,24(sp)
    800029e8:	01013403          	ld	s0,16(sp)
    800029ec:	00813483          	ld	s1,8(sp)
    800029f0:	02010113          	addi	sp,sp,32
    800029f4:	00008067          	ret

00000000800029f8 <_ZN3TCB14initializeIdleEv>:
{
    800029f8:	fd010113          	addi	sp,sp,-48
    800029fc:	02113423          	sd	ra,40(sp)
    80002a00:	02813023          	sd	s0,32(sp)
    80002a04:	00913c23          	sd	s1,24(sp)
    80002a08:	01213823          	sd	s2,16(sp)
    80002a0c:	01313423          	sd	s3,8(sp)
    80002a10:	03010413          	addi	s0,sp,48
    void* stackBase = MemoryAllocator::getInstance().mem_alloc(blocks);
    80002a14:	00000097          	auipc	ra,0x0
    80002a18:	27c080e7          	jalr	636(ra) # 80002c90 <_ZN15MemoryAllocator11getInstanceEv>
    80002a1c:	04000593          	li	a1,64
    80002a20:	00000097          	auipc	ra,0x0
    80002a24:	2cc080e7          	jalr	716(ra) # 80002cec <_ZN15MemoryAllocator9mem_allocEm>
    if (stackBase == nullptr) return -1;
    80002a28:	08050263          	beqz	a0,80002aac <_ZN3TCB14initializeIdleEv+0xb4>
    80002a2c:	00050493          	mv	s1,a0
    unsigned long* stackTop = (unsigned long*)((char*)stackBase + DEFAULT_STACK_SIZE);
    80002a30:	000019b7          	lui	s3,0x1
    80002a34:	013509b3          	add	s3,a0,s3
    idleThread = new TCB(idleBody, nullptr, stackTop,true);
    80002a38:	09800513          	li	a0,152
    80002a3c:	00000097          	auipc	ra,0x0
    80002a40:	f78080e7          	jalr	-136(ra) # 800029b4 <_ZN3TCBnwEm>
    80002a44:	00050913          	mv	s2,a0
    80002a48:	00100713          	li	a4,1
    80002a4c:	00098693          	mv	a3,s3
    80002a50:	00000613          	li	a2,0
    80002a54:	00000597          	auipc	a1,0x0
    80002a58:	d3458593          	addi	a1,a1,-716 # 80002788 <_ZN3TCB8idleBodyEPv>
    80002a5c:	00000097          	auipc	ra,0x0
    80002a60:	db0080e7          	jalr	-592(ra) # 8000280c <_ZN3TCBC1EPFvPvES0_Pmb>
    80002a64:	00009797          	auipc	a5,0x9
    80002a68:	4127be23          	sd	s2,1052(a5) # 8000be80 <_ZN3TCB10idleThreadE>
    if (idleThread == nullptr)
    80002a6c:	02090263          	beqz	s2,80002a90 <_ZN3TCB14initializeIdleEv+0x98>
    return 0;
    80002a70:	00000513          	li	a0,0
}
    80002a74:	02813083          	ld	ra,40(sp)
    80002a78:	02013403          	ld	s0,32(sp)
    80002a7c:	01813483          	ld	s1,24(sp)
    80002a80:	01013903          	ld	s2,16(sp)
    80002a84:	00813983          	ld	s3,8(sp)
    80002a88:	03010113          	addi	sp,sp,48
    80002a8c:	00008067          	ret
        MemoryAllocator::getInstance().mem_free(stackBase);
    80002a90:	00000097          	auipc	ra,0x0
    80002a94:	200080e7          	jalr	512(ra) # 80002c90 <_ZN15MemoryAllocator11getInstanceEv>
    80002a98:	00048593          	mv	a1,s1
    80002a9c:	00000097          	auipc	ra,0x0
    80002aa0:	2fc080e7          	jalr	764(ra) # 80002d98 <_ZN15MemoryAllocator8mem_freeEPv>
        return -1;
    80002aa4:	fff00513          	li	a0,-1
    80002aa8:	fcdff06f          	j	80002a74 <_ZN3TCB14initializeIdleEv+0x7c>
    if (stackBase == nullptr) return -1;
    80002aac:	fff00513          	li	a0,-1
    80002ab0:	fc5ff06f          	j	80002a74 <_ZN3TCB14initializeIdleEv+0x7c>

0000000080002ab4 <_ZN3TCBdlEPv>:

void TCB::operator delete(void* ptr)
{
    80002ab4:	fe010113          	addi	sp,sp,-32
    80002ab8:	00113c23          	sd	ra,24(sp)
    80002abc:	00813823          	sd	s0,16(sp)
    80002ac0:	00913423          	sd	s1,8(sp)
    80002ac4:	02010413          	addi	s0,sp,32
    80002ac8:	00050493          	mv	s1,a0
    MemoryAllocator::getInstance().mem_free(ptr);
    80002acc:	00000097          	auipc	ra,0x0
    80002ad0:	1c4080e7          	jalr	452(ra) # 80002c90 <_ZN15MemoryAllocator11getInstanceEv>
    80002ad4:	00048593          	mv	a1,s1
    80002ad8:	00000097          	auipc	ra,0x0
    80002adc:	2c0080e7          	jalr	704(ra) # 80002d98 <_ZN15MemoryAllocator8mem_freeEPv>
    80002ae0:	01813083          	ld	ra,24(sp)
    80002ae4:	01013403          	ld	s0,16(sp)
    80002ae8:	00813483          	ld	s1,8(sp)
    80002aec:	02010113          	addi	sp,sp,32
    80002af0:	00008067          	ret

0000000080002af4 <_ZN13ConsoleBufferC1Ev>:
#include "../h/ConsoleBuffer.hpp"

ConsoleBuffer::ConsoleBuffer() : head(0), tail(0), count(0) {}
    80002af4:	ff010113          	addi	sp,sp,-16
    80002af8:	00813423          	sd	s0,8(sp)
    80002afc:	01010413          	addi	s0,sp,16
    80002b00:	10052023          	sw	zero,256(a0)
    80002b04:	10052223          	sw	zero,260(a0)
    80002b08:	10052423          	sw	zero,264(a0)
    80002b0c:	00813403          	ld	s0,8(sp)
    80002b10:	01010113          	addi	sp,sp,16
    80002b14:	00008067          	ret

0000000080002b18 <_ZNK13ConsoleBuffer7isEmptyEv>:

bool ConsoleBuffer::isEmpty() const
{
    80002b18:	ff010113          	addi	sp,sp,-16
    80002b1c:	00813423          	sd	s0,8(sp)
    80002b20:	01010413          	addi	s0,sp,16
    return count == 0;
    80002b24:	10852503          	lw	a0,264(a0)
}
    80002b28:	00153513          	seqz	a0,a0
    80002b2c:	00813403          	ld	s0,8(sp)
    80002b30:	01010113          	addi	sp,sp,16
    80002b34:	00008067          	ret

0000000080002b38 <_ZNK13ConsoleBuffer6isFullEv>:

bool ConsoleBuffer::isFull() const
{
    80002b38:	ff010113          	addi	sp,sp,-16
    80002b3c:	00813423          	sd	s0,8(sp)
    80002b40:	01010413          	addi	s0,sp,16
    return count == BUFFER_SIZE;
    80002b44:	10852503          	lw	a0,264(a0)
    80002b48:	f0050513          	addi	a0,a0,-256
}
    80002b4c:	00153513          	seqz	a0,a0
    80002b50:	00813403          	ld	s0,8(sp)
    80002b54:	01010113          	addi	sp,sp,16
    80002b58:	00008067          	ret

0000000080002b5c <_ZN13ConsoleBuffer3putEc>:

int ConsoleBuffer::put(char c)
{
    80002b5c:	fe010113          	addi	sp,sp,-32
    80002b60:	00113c23          	sd	ra,24(sp)
    80002b64:	00813823          	sd	s0,16(sp)
    80002b68:	00913423          	sd	s1,8(sp)
    80002b6c:	01213023          	sd	s2,0(sp)
    80002b70:	02010413          	addi	s0,sp,32
    80002b74:	00050493          	mv	s1,a0
    80002b78:	00058913          	mv	s2,a1
    if (isFull()) return -1;
    80002b7c:	00000097          	auipc	ra,0x0
    80002b80:	fbc080e7          	jalr	-68(ra) # 80002b38 <_ZNK13ConsoleBuffer6isFullEv>
    80002b84:	04051463          	bnez	a0,80002bcc <_ZN13ConsoleBuffer3putEc+0x70>

    buffer[tail] = c;
    80002b88:	1044a783          	lw	a5,260(s1)
    80002b8c:	02079713          	slli	a4,a5,0x20
    80002b90:	02075713          	srli	a4,a4,0x20
    80002b94:	00e48733          	add	a4,s1,a4
    80002b98:	01270023          	sb	s2,0(a4)
    tail = (tail + 1) % BUFFER_SIZE;
    80002b9c:	0017879b          	addiw	a5,a5,1
    80002ba0:	0ff7f793          	andi	a5,a5,255
    80002ba4:	10f4a223          	sw	a5,260(s1)
    count++;
    80002ba8:	1084a783          	lw	a5,264(s1)
    80002bac:	0017879b          	addiw	a5,a5,1
    80002bb0:	10f4a423          	sw	a5,264(s1)
    return 0;
}
    80002bb4:	01813083          	ld	ra,24(sp)
    80002bb8:	01013403          	ld	s0,16(sp)
    80002bbc:	00813483          	ld	s1,8(sp)
    80002bc0:	00013903          	ld	s2,0(sp)
    80002bc4:	02010113          	addi	sp,sp,32
    80002bc8:	00008067          	ret
    if (isFull()) return -1;
    80002bcc:	fff00513          	li	a0,-1
    80002bd0:	fe5ff06f          	j	80002bb4 <_ZN13ConsoleBuffer3putEc+0x58>

0000000080002bd4 <_ZN13ConsoleBuffer3getERc>:

int ConsoleBuffer::get(char& c)
{
    80002bd4:	fe010113          	addi	sp,sp,-32
    80002bd8:	00113c23          	sd	ra,24(sp)
    80002bdc:	00813823          	sd	s0,16(sp)
    80002be0:	00913423          	sd	s1,8(sp)
    80002be4:	01213023          	sd	s2,0(sp)
    80002be8:	02010413          	addi	s0,sp,32
    80002bec:	00050493          	mv	s1,a0
    80002bf0:	00058913          	mv	s2,a1
    if (isEmpty()) return -1;
    80002bf4:	00000097          	auipc	ra,0x0
    80002bf8:	f24080e7          	jalr	-220(ra) # 80002b18 <_ZNK13ConsoleBuffer7isEmptyEv>
    80002bfc:	04051463          	bnez	a0,80002c44 <_ZN13ConsoleBuffer3getERc+0x70>

    c = buffer[head];
    80002c00:	1004e783          	lwu	a5,256(s1)
    80002c04:	00f487b3          	add	a5,s1,a5
    80002c08:	0007c783          	lbu	a5,0(a5)
    80002c0c:	00f90023          	sb	a5,0(s2)
    head = (head + 1) % BUFFER_SIZE;
    80002c10:	1004a783          	lw	a5,256(s1)
    80002c14:	0017879b          	addiw	a5,a5,1
    80002c18:	0ff7f793          	andi	a5,a5,255
    80002c1c:	10f4a023          	sw	a5,256(s1)
    count--;
    80002c20:	1084a783          	lw	a5,264(s1)
    80002c24:	fff7879b          	addiw	a5,a5,-1
    80002c28:	10f4a423          	sw	a5,264(s1)
    return 0;
}
    80002c2c:	01813083          	ld	ra,24(sp)
    80002c30:	01013403          	ld	s0,16(sp)
    80002c34:	00813483          	ld	s1,8(sp)
    80002c38:	00013903          	ld	s2,0(sp)
    80002c3c:	02010113          	addi	sp,sp,32
    80002c40:	00008067          	ret
    if (isEmpty()) return -1;
    80002c44:	fff00513          	li	a0,-1
    80002c48:	fe5ff06f          	j	80002c2c <_ZN13ConsoleBuffer3getERc+0x58>

0000000080002c4c <_ZN15MemoryAllocatorC1Ev>:
#include "../h/MemoryAllocator.hpp"

MemoryAllocator::MemoryAllocator() {
    80002c4c:	ff010113          	addi	sp,sp,-16
    80002c50:	00813423          	sd	s0,8(sp)
    80002c54:	01010413          	addi	s0,sp,16
    freeHead = (FreeBlock*) HEAP_START_ADDR;
    80002c58:	00009797          	auipc	a5,0x9
    80002c5c:	f107b783          	ld	a5,-240(a5) # 8000bb68 <_GLOBAL_OFFSET_TABLE_+0x18>
    80002c60:	0007b783          	ld	a5,0(a5)
    80002c64:	00f53023          	sd	a5,0(a0)

    freeHead->size = (char*) HEAP_END_ADDR - (char*) HEAP_START_ADDR;
    80002c68:	00009717          	auipc	a4,0x9
    80002c6c:	f3073703          	ld	a4,-208(a4) # 8000bb98 <_GLOBAL_OFFSET_TABLE_+0x48>
    80002c70:	00073703          	ld	a4,0(a4)
    80002c74:	40f70733          	sub	a4,a4,a5
    80002c78:	00e7b423          	sd	a4,8(a5)
    freeHead->next = nullptr;
    80002c7c:	00053783          	ld	a5,0(a0)
    80002c80:	0007b023          	sd	zero,0(a5)
}
    80002c84:	00813403          	ld	s0,8(sp)
    80002c88:	01010113          	addi	sp,sp,16
    80002c8c:	00008067          	ret

0000000080002c90 <_ZN15MemoryAllocator11getInstanceEv>:

MemoryAllocator& MemoryAllocator::getInstance() {

    static MemoryAllocator allocator;
    80002c90:	00009797          	auipc	a5,0x9
    80002c94:	2007c783          	lbu	a5,512(a5) # 8000be90 <_ZGVZN15MemoryAllocator11getInstanceEvE9allocator>
    80002c98:	00078863          	beqz	a5,80002ca8 <_ZN15MemoryAllocator11getInstanceEv+0x18>
    return allocator;
}
    80002c9c:	00009517          	auipc	a0,0x9
    80002ca0:	1fc50513          	addi	a0,a0,508 # 8000be98 <_ZZN15MemoryAllocator11getInstanceEvE9allocator>
    80002ca4:	00008067          	ret
MemoryAllocator& MemoryAllocator::getInstance() {
    80002ca8:	ff010113          	addi	sp,sp,-16
    80002cac:	00113423          	sd	ra,8(sp)
    80002cb0:	00813023          	sd	s0,0(sp)
    80002cb4:	01010413          	addi	s0,sp,16
    static MemoryAllocator allocator;
    80002cb8:	00009517          	auipc	a0,0x9
    80002cbc:	1e050513          	addi	a0,a0,480 # 8000be98 <_ZZN15MemoryAllocator11getInstanceEvE9allocator>
    80002cc0:	00000097          	auipc	ra,0x0
    80002cc4:	f8c080e7          	jalr	-116(ra) # 80002c4c <_ZN15MemoryAllocatorC1Ev>
    80002cc8:	00100793          	li	a5,1
    80002ccc:	00009717          	auipc	a4,0x9
    80002cd0:	1cf70223          	sb	a5,452(a4) # 8000be90 <_ZGVZN15MemoryAllocator11getInstanceEvE9allocator>
}
    80002cd4:	00009517          	auipc	a0,0x9
    80002cd8:	1c450513          	addi	a0,a0,452 # 8000be98 <_ZZN15MemoryAllocator11getInstanceEvE9allocator>
    80002cdc:	00813083          	ld	ra,8(sp)
    80002ce0:	00013403          	ld	s0,0(sp)
    80002ce4:	01010113          	addi	sp,sp,16
    80002ce8:	00008067          	ret

0000000080002cec <_ZN15MemoryAllocator9mem_allocEm>:

void* MemoryAllocator::mem_alloc(size_t size) {
    80002cec:	ff010113          	addi	sp,sp,-16
    80002cf0:	00813423          	sd	s0,8(sp)
    80002cf4:	01010413          	addi	s0,sp,16
    if (size == 0) return nullptr;
    80002cf8:	08058c63          	beqz	a1,80002d90 <_ZN15MemoryAllocator9mem_allocEm+0xa4>
    80002cfc:	00050613          	mv	a2,a0
    size_t totalSize = size * MEM_BLOCK_SIZE + sizeof(FreeBlock);
    80002d00:	00659593          	slli	a1,a1,0x6
    totalSize = (totalSize + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE * MEM_BLOCK_SIZE;
    80002d04:	04058793          	addi	a5,a1,64

    FreeBlock* current = freeHead, *prev = nullptr;
    80002d08:	00053503          	ld	a0,0(a0)
    80002d0c:	00000693          	li	a3,0
    while (current != nullptr && current->size < totalSize)
    80002d10:	00050c63          	beqz	a0,80002d28 <_ZN15MemoryAllocator9mem_allocEm+0x3c>
    80002d14:	00853703          	ld	a4,8(a0)
    80002d18:	00f77863          	bgeu	a4,a5,80002d28 <_ZN15MemoryAllocator9mem_allocEm+0x3c>
    {
        prev = current;
    80002d1c:	00050693          	mv	a3,a0
        current = current->next;
    80002d20:	00053503          	ld	a0,0(a0)
    while (current != nullptr && current->size < totalSize)
    80002d24:	fedff06f          	j	80002d10 <_ZN15MemoryAllocator9mem_allocEm+0x24>
    }

    if (current == nullptr) return nullptr;
    80002d28:	02050c63          	beqz	a0,80002d60 <_ZN15MemoryAllocator9mem_allocEm+0x74>

    size_t rest = current->size - totalSize;
    80002d2c:	00853703          	ld	a4,8(a0)
    80002d30:	40f70733          	sub	a4,a4,a5
    if (rest >= MEM_BLOCK_SIZE + sizeof(FreeBlock))
    80002d34:	04f00593          	li	a1,79
    80002d38:	02e5fe63          	bgeu	a1,a4,80002d74 <_ZN15MemoryAllocator9mem_allocEm+0x88>
    {
        FreeBlock* newBlock = (FreeBlock*)((char*)current + totalSize);
    80002d3c:	00f505b3          	add	a1,a0,a5
        newBlock->size = rest;
    80002d40:	00e5b423          	sd	a4,8(a1)
        newBlock->next = current->next;
    80002d44:	00053703          	ld	a4,0(a0)
    80002d48:	00e5b023          	sd	a4,0(a1)

        if (prev == nullptr) freeHead = newBlock;
    80002d4c:	02068063          	beqz	a3,80002d6c <_ZN15MemoryAllocator9mem_allocEm+0x80>
        else prev->next = newBlock;
    80002d50:	00b6b023          	sd	a1,0(a3)

        current->size = totalSize;
    80002d54:	00f53423          	sd	a5,8(a0)
    {
        if (prev == nullptr) freeHead = current->next;
        else prev->next = current->next;
    }

    current->next = nullptr;
    80002d58:	00053023          	sd	zero,0(a0)
    return (char*)current + sizeof(FreeBlock);
    80002d5c:	01050513          	addi	a0,a0,16
}
    80002d60:	00813403          	ld	s0,8(sp)
    80002d64:	01010113          	addi	sp,sp,16
    80002d68:	00008067          	ret
        if (prev == nullptr) freeHead = newBlock;
    80002d6c:	00b63023          	sd	a1,0(a2)
    80002d70:	fe5ff06f          	j	80002d54 <_ZN15MemoryAllocator9mem_allocEm+0x68>
        if (prev == nullptr) freeHead = current->next;
    80002d74:	00068863          	beqz	a3,80002d84 <_ZN15MemoryAllocator9mem_allocEm+0x98>
        else prev->next = current->next;
    80002d78:	00053783          	ld	a5,0(a0)
    80002d7c:	00f6b023          	sd	a5,0(a3)
    80002d80:	fd9ff06f          	j	80002d58 <_ZN15MemoryAllocator9mem_allocEm+0x6c>
        if (prev == nullptr) freeHead = current->next;
    80002d84:	00053783          	ld	a5,0(a0)
    80002d88:	00f63023          	sd	a5,0(a2)
    80002d8c:	fcdff06f          	j	80002d58 <_ZN15MemoryAllocator9mem_allocEm+0x6c>
    if (size == 0) return nullptr;
    80002d90:	00000513          	li	a0,0
    80002d94:	fcdff06f          	j	80002d60 <_ZN15MemoryAllocator9mem_allocEm+0x74>

0000000080002d98 <_ZN15MemoryAllocator8mem_freeEPv>:



int MemoryAllocator::mem_free(void* ptr) {
    80002d98:	ff010113          	addi	sp,sp,-16
    80002d9c:	00813423          	sd	s0,8(sp)
    80002da0:	01010413          	addi	s0,sp,16
    if (ptr == nullptr) return -1;
    80002da4:	0a058063          	beqz	a1,80002e44 <_ZN15MemoryAllocator8mem_freeEPv+0xac>

    FreeBlock* block = (FreeBlock*)((char*)ptr - sizeof(FreeBlock));
    80002da8:	ff058693          	addi	a3,a1,-16
    FreeBlock* current = freeHead, *prev = nullptr;
    80002dac:	00053783          	ld	a5,0(a0)
    80002db0:	00000713          	li	a4,0
    while (current != nullptr && (char*)current < (char*)block)
    80002db4:	00078a63          	beqz	a5,80002dc8 <_ZN15MemoryAllocator8mem_freeEPv+0x30>
    80002db8:	00d7f863          	bgeu	a5,a3,80002dc8 <_ZN15MemoryAllocator8mem_freeEPv+0x30>
    {
        prev = current;
    80002dbc:	00078713          	mv	a4,a5
        current = current->next;
    80002dc0:	0007b783          	ld	a5,0(a5)
    while (current != nullptr && (char*)current < (char*)block)
    80002dc4:	ff1ff06f          	j	80002db4 <_ZN15MemoryAllocator8mem_freeEPv+0x1c>
    }

    if (prev == nullptr)
    80002dc8:	02070e63          	beqz	a4,80002e04 <_ZN15MemoryAllocator8mem_freeEPv+0x6c>
        block->next = current;
        freeHead = block;
    }
    else
    {
        block->next = current;
    80002dcc:	fef5b823          	sd	a5,-16(a1)
        prev->next = block;
    80002dd0:	00d73023          	sd	a3,0(a4)
    }

    if (current != nullptr && (char*)block + block->size == (char*)current)
    80002dd4:	00078863          	beqz	a5,80002de4 <_ZN15MemoryAllocator8mem_freeEPv+0x4c>
    80002dd8:	ff85b603          	ld	a2,-8(a1)
    80002ddc:	00c68533          	add	a0,a3,a2
    80002de0:	02f50863          	beq	a0,a5,80002e10 <_ZN15MemoryAllocator8mem_freeEPv+0x78>
    {
        block->size += current->size;
        block->next = current->next;
    }
    if (prev != nullptr && (char*)prev + prev->size == (char*)block)
    80002de4:	06070463          	beqz	a4,80002e4c <_ZN15MemoryAllocator8mem_freeEPv+0xb4>
    80002de8:	00873783          	ld	a5,8(a4)
    80002dec:	00f70633          	add	a2,a4,a5
    80002df0:	02d60c63          	beq	a2,a3,80002e28 <_ZN15MemoryAllocator8mem_freeEPv+0x90>
    {
        prev->size += block->size;
        prev->next = block->next;
    }

    return 0;
    80002df4:	00000513          	li	a0,0
}
    80002df8:	00813403          	ld	s0,8(sp)
    80002dfc:	01010113          	addi	sp,sp,16
    80002e00:	00008067          	ret
        block->next = current;
    80002e04:	fef5b823          	sd	a5,-16(a1)
        freeHead = block;
    80002e08:	00d53023          	sd	a3,0(a0)
    80002e0c:	fc9ff06f          	j	80002dd4 <_ZN15MemoryAllocator8mem_freeEPv+0x3c>
        block->size += current->size;
    80002e10:	0087b503          	ld	a0,8(a5)
    80002e14:	00a60633          	add	a2,a2,a0
    80002e18:	fec5bc23          	sd	a2,-8(a1)
        block->next = current->next;
    80002e1c:	0007b783          	ld	a5,0(a5)
    80002e20:	fef5b823          	sd	a5,-16(a1)
    80002e24:	fc1ff06f          	j	80002de4 <_ZN15MemoryAllocator8mem_freeEPv+0x4c>
        prev->size += block->size;
    80002e28:	ff85b683          	ld	a3,-8(a1)
    80002e2c:	00d787b3          	add	a5,a5,a3
    80002e30:	00f73423          	sd	a5,8(a4)
        prev->next = block->next;
    80002e34:	ff05b783          	ld	a5,-16(a1)
    80002e38:	00f73023          	sd	a5,0(a4)
    return 0;
    80002e3c:	00000513          	li	a0,0
    80002e40:	fb9ff06f          	j	80002df8 <_ZN15MemoryAllocator8mem_freeEPv+0x60>
    if (ptr == nullptr) return -1;
    80002e44:	fff00513          	li	a0,-1
    80002e48:	fb1ff06f          	j	80002df8 <_ZN15MemoryAllocator8mem_freeEPv+0x60>
    return 0;
    80002e4c:	00000513          	li	a0,0
    80002e50:	fa9ff06f          	j	80002df8 <_ZN15MemoryAllocator8mem_freeEPv+0x60>

0000000080002e54 <_ZN10KSemaphoreC1Ej>:
#include "../h/KSemaphore.hpp"

KSemaphore::KSemaphore(unsigned init) :
    80002e54:	ff010113          	addi	sp,sp,-16
    80002e58:	00813423          	sd	s0,8(sp)
    80002e5c:	01010413          	addi	s0,sp,16
    value((int)init),
    closed(false),
    head(nullptr),
    tail(nullptr)
    80002e60:	00b52023          	sw	a1,0(a0)
    80002e64:	00050223          	sb	zero,4(a0)
    80002e68:	00053423          	sd	zero,8(a0)
    80002e6c:	00053823          	sd	zero,16(a0)
{}
    80002e70:	00813403          	ld	s0,8(sp)
    80002e74:	01010113          	addi	sp,sp,16
    80002e78:	00008067          	ret

0000000080002e7c <_ZN10KSemaphorenwEm>:

void* KSemaphore::operator new(size_t size) {
    80002e7c:	fe010113          	addi	sp,sp,-32
    80002e80:	00113c23          	sd	ra,24(sp)
    80002e84:	00813823          	sd	s0,16(sp)
    80002e88:	00913423          	sd	s1,8(sp)
    80002e8c:	02010413          	addi	s0,sp,32
    size_t blocks =
        (size + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;
    80002e90:	03f50493          	addi	s1,a0,63
    size_t blocks =
    80002e94:	0064d493          	srli	s1,s1,0x6

    return MemoryAllocator::getInstance().mem_alloc(blocks);
    80002e98:	00000097          	auipc	ra,0x0
    80002e9c:	df8080e7          	jalr	-520(ra) # 80002c90 <_ZN15MemoryAllocator11getInstanceEv>
    80002ea0:	00048593          	mv	a1,s1
    80002ea4:	00000097          	auipc	ra,0x0
    80002ea8:	e48080e7          	jalr	-440(ra) # 80002cec <_ZN15MemoryAllocator9mem_allocEm>
}
    80002eac:	01813083          	ld	ra,24(sp)
    80002eb0:	01013403          	ld	s0,16(sp)
    80002eb4:	00813483          	ld	s1,8(sp)
    80002eb8:	02010113          	addi	sp,sp,32
    80002ebc:	00008067          	ret

0000000080002ec0 <_ZN10KSemaphoredlEPv>:

void KSemaphore::operator delete(void* ptr){
    80002ec0:	fe010113          	addi	sp,sp,-32
    80002ec4:	00113c23          	sd	ra,24(sp)
    80002ec8:	00813823          	sd	s0,16(sp)
    80002ecc:	00913423          	sd	s1,8(sp)
    80002ed0:	02010413          	addi	s0,sp,32
    80002ed4:	00050493          	mv	s1,a0
    MemoryAllocator::getInstance().mem_free(ptr);
    80002ed8:	00000097          	auipc	ra,0x0
    80002edc:	db8080e7          	jalr	-584(ra) # 80002c90 <_ZN15MemoryAllocator11getInstanceEv>
    80002ee0:	00048593          	mv	a1,s1
    80002ee4:	00000097          	auipc	ra,0x0
    80002ee8:	eb4080e7          	jalr	-332(ra) # 80002d98 <_ZN15MemoryAllocator8mem_freeEPv>
}
    80002eec:	01813083          	ld	ra,24(sp)
    80002ef0:	01013403          	ld	s0,16(sp)
    80002ef4:	00813483          	ld	s1,8(sp)
    80002ef8:	02010113          	addi	sp,sp,32
    80002efc:	00008067          	ret

0000000080002f00 <_ZN10KSemaphore5blockEj>:

int KSemaphore::block(unsigned n)
{
    80002f00:	fd010113          	addi	sp,sp,-48
    80002f04:	02113423          	sd	ra,40(sp)
    80002f08:	02813023          	sd	s0,32(sp)
    80002f0c:	00913c23          	sd	s1,24(sp)
    80002f10:	01213823          	sd	s2,16(sp)
    80002f14:	01313423          	sd	s3,8(sp)
    80002f18:	03010413          	addi	s0,sp,48
        return running;
    80002f1c:	00009797          	auipc	a5,0x9
    80002f20:	c747b783          	ld	a5,-908(a5) # 8000bb90 <_GLOBAL_OFFSET_TABLE_+0x40>
    80002f24:	0007b983          	ld	s3,0(a5)
    TCB* running = TCB::getRunning();
    if (!running) return -1;
    80002f28:	08098063          	beqz	s3,80002fa8 <_ZN10KSemaphore5blockEj+0xa8>
    80002f2c:	00050493          	mv	s1,a0
    80002f30:	00058913          	mv	s2,a1

    size_t blocks = (sizeof(Node) + MEM_BLOCK_SIZE - 1) / MEM_BLOCK_SIZE;
    Node* node = (Node*)MemoryAllocator::getInstance().mem_alloc(blocks);
    80002f34:	00000097          	auipc	ra,0x0
    80002f38:	d5c080e7          	jalr	-676(ra) # 80002c90 <_ZN15MemoryAllocator11getInstanceEv>
    80002f3c:	00100593          	li	a1,1
    80002f40:	00000097          	auipc	ra,0x0
    80002f44:	dac080e7          	jalr	-596(ra) # 80002cec <_ZN15MemoryAllocator9mem_allocEm>

    if (!node) return -1;
    80002f48:	06050463          	beqz	a0,80002fb0 <_ZN10KSemaphore5blockEj+0xb0>
    node->thread = running;
    80002f4c:	01353023          	sd	s3,0(a0)
    node->requested = n;
    80002f50:	01252423          	sw	s2,8(a0)
    node->next = nullptr;
    80002f54:	00053823          	sd	zero,16(a0)

    if (!head) head = tail = node;
    80002f58:	0084b783          	ld	a5,8(s1)
    80002f5c:	04078063          	beqz	a5,80002f9c <_ZN10KSemaphore5blockEj+0x9c>
    else
    {
        tail->next = node;
    80002f60:	0104b783          	ld	a5,16(s1)
    80002f64:	00a7b823          	sd	a0,16(a5)
        tail = node;
    80002f68:	00a4b823          	sd	a0,16(s1)
        blocked = block;
    80002f6c:	00100793          	li	a5,1
    80002f70:	06f98923          	sb	a5,114(s3) # 1072 <_entry-0x7fffef8e>
    }

    running->setBlocked(true);
    TCB::dispatch();
    80002f74:	00000097          	auipc	ra,0x0
    80002f78:	99c080e7          	jalr	-1636(ra) # 80002910 <_ZN3TCB8dispatchEv>
    return 0;
    80002f7c:	00000513          	li	a0,0
}
    80002f80:	02813083          	ld	ra,40(sp)
    80002f84:	02013403          	ld	s0,32(sp)
    80002f88:	01813483          	ld	s1,24(sp)
    80002f8c:	01013903          	ld	s2,16(sp)
    80002f90:	00813983          	ld	s3,8(sp)
    80002f94:	03010113          	addi	sp,sp,48
    80002f98:	00008067          	ret
    if (!head) head = tail = node;
    80002f9c:	00a4b823          	sd	a0,16(s1)
    80002fa0:	00a4b423          	sd	a0,8(s1)
    80002fa4:	fc9ff06f          	j	80002f6c <_ZN10KSemaphore5blockEj+0x6c>
    if (!running) return -1;
    80002fa8:	fff00513          	li	a0,-1
    80002fac:	fd5ff06f          	j	80002f80 <_ZN10KSemaphore5blockEj+0x80>
    if (!node) return -1;
    80002fb0:	fff00513          	li	a0,-1
    80002fb4:	fcdff06f          	j	80002f80 <_ZN10KSemaphore5blockEj+0x80>

0000000080002fb8 <_ZN10KSemaphore7unblockEv>:

TCB* KSemaphore::unblock()
{
    80002fb8:	fe010113          	addi	sp,sp,-32
    80002fbc:	00113c23          	sd	ra,24(sp)
    80002fc0:	00813823          	sd	s0,16(sp)
    80002fc4:	00913423          	sd	s1,8(sp)
    80002fc8:	01213023          	sd	s2,0(sp)
    80002fcc:	02010413          	addi	s0,sp,32
    if (!head) return nullptr;
    80002fd0:	00853483          	ld	s1,8(a0)
    80002fd4:	06048463          	beqz	s1,8000303c <_ZN10KSemaphore7unblockEv+0x84>
    Node* first = head;

    if (!head->next)
    80002fd8:	0104b783          	ld	a5,16(s1)
    80002fdc:	04078c63          	beqz	a5,80003034 <_ZN10KSemaphore7unblockEv+0x7c>
    {
        tail = nullptr;
    }
    head = head->next;
    80002fe0:	0104b783          	ld	a5,16(s1)
    80002fe4:	00f53423          	sd	a5,8(a0)
    TCB* released = first->thread;
    80002fe8:	0004b903          	ld	s2,0(s1)
    80002fec:	06090923          	sb	zero,114(s2)
    released->setBlocked(false);
    Scheduler::getInstance().put(released);
    80002ff0:	fffff097          	auipc	ra,0xfffff
    80002ff4:	d4c080e7          	jalr	-692(ra) # 80001d3c <_ZN9Scheduler11getInstanceEv>
    80002ff8:	00090593          	mv	a1,s2
    80002ffc:	fffff097          	auipc	ra,0xfffff
    80003000:	d9c080e7          	jalr	-612(ra) # 80001d98 <_ZN9Scheduler3putEP3TCB>

    MemoryAllocator::getInstance().mem_free(first);
    80003004:	00000097          	auipc	ra,0x0
    80003008:	c8c080e7          	jalr	-884(ra) # 80002c90 <_ZN15MemoryAllocator11getInstanceEv>
    8000300c:	00048593          	mv	a1,s1
    80003010:	00000097          	auipc	ra,0x0
    80003014:	d88080e7          	jalr	-632(ra) # 80002d98 <_ZN15MemoryAllocator8mem_freeEPv>

    return released;
}
    80003018:	00090513          	mv	a0,s2
    8000301c:	01813083          	ld	ra,24(sp)
    80003020:	01013403          	ld	s0,16(sp)
    80003024:	00813483          	ld	s1,8(sp)
    80003028:	00013903          	ld	s2,0(sp)
    8000302c:	02010113          	addi	sp,sp,32
    80003030:	00008067          	ret
        tail = nullptr;
    80003034:	00053823          	sd	zero,16(a0)
    80003038:	fa9ff06f          	j	80002fe0 <_ZN10KSemaphore7unblockEv+0x28>
    if (!head) return nullptr;
    8000303c:	00048913          	mv	s2,s1
    80003040:	fd9ff06f          	j	80003018 <_ZN10KSemaphore7unblockEv+0x60>

0000000080003044 <_ZN10KSemaphore5closeEv>:
    return wait_n(1);
}

int KSemaphore::close()
{
    if (closed) return -1;
    80003044:	00454783          	lbu	a5,4(a0)
    80003048:	04079863          	bnez	a5,80003098 <_ZN10KSemaphore5closeEv+0x54>
{
    8000304c:	fe010113          	addi	sp,sp,-32
    80003050:	00113c23          	sd	ra,24(sp)
    80003054:	00813823          	sd	s0,16(sp)
    80003058:	00913423          	sd	s1,8(sp)
    8000305c:	02010413          	addi	s0,sp,32
    80003060:	00050493          	mv	s1,a0

    closed = true;
    80003064:	00100793          	li	a5,1
    80003068:	00f50223          	sb	a5,4(a0)

    while (head)
    8000306c:	0084b783          	ld	a5,8(s1)
    80003070:	02078863          	beqz	a5,800030a0 <_ZN10KSemaphore5closeEv+0x5c>
    {
        TCB* thread = head->thread;
    80003074:	0007b783          	ld	a5,0(a5)
        waitError = value;
    80003078:	00100713          	li	a4,1
    8000307c:	06e789a3          	sb	a4,115(a5)
        thread->setWaitError(true);

        if (unblock() == nullptr)
    80003080:	00048513          	mv	a0,s1
    80003084:	00000097          	auipc	ra,0x0
    80003088:	f34080e7          	jalr	-204(ra) # 80002fb8 <_ZN10KSemaphore7unblockEv>
    8000308c:	fe0510e3          	bnez	a0,8000306c <_ZN10KSemaphore5closeEv+0x28>
        {
            return -1;
    80003090:	fff00513          	li	a0,-1
    80003094:	0100006f          	j	800030a4 <_ZN10KSemaphore5closeEv+0x60>
    if (closed) return -1;
    80003098:	fff00513          	li	a0,-1
        }
    }

    return 0;
}
    8000309c:	00008067          	ret
    return 0;
    800030a0:	00000513          	li	a0,0
}
    800030a4:	01813083          	ld	ra,24(sp)
    800030a8:	01013403          	ld	s0,16(sp)
    800030ac:	00813483          	ld	s1,8(sp)
    800030b0:	02010113          	addi	sp,sp,32
    800030b4:	00008067          	ret

00000000800030b8 <_ZN10KSemaphore6wait_nEj>:

int KSemaphore::wait_n(unsigned n)
{
    if (closed) return -1;
    800030b8:	00454783          	lbu	a5,4(a0)
    800030bc:	06079c63          	bnez	a5,80003134 <_ZN10KSemaphore6wait_nEj+0x7c>
    if (n == 0) return -1;
    800030c0:	06058e63          	beqz	a1,8000313c <_ZN10KSemaphore6wait_nEj+0x84>

    if (value >= (int)n)
    800030c4:	00052783          	lw	a5,0(a0)
    800030c8:	0005871b          	sext.w	a4,a1
    800030cc:	00e7ca63          	blt	a5,a4,800030e0 <_ZN10KSemaphore6wait_nEj+0x28>
    {
        value -= (int)n;
    800030d0:	40e787bb          	subw	a5,a5,a4
    800030d4:	00f52023          	sw	a5,0(a0)
        running->setWaitError(false);
        if (block(n) < 0) return -1;
        if (running->getWaitError()) return -1;
    }

    return 0;
    800030d8:	00000513          	li	a0,0
    800030dc:	00008067          	ret
{
    800030e0:	fe010113          	addi	sp,sp,-32
    800030e4:	00113c23          	sd	ra,24(sp)
    800030e8:	00813823          	sd	s0,16(sp)
    800030ec:	00913423          	sd	s1,8(sp)
    800030f0:	02010413          	addi	s0,sp,32
        return running;
    800030f4:	00009797          	auipc	a5,0x9
    800030f8:	a9c7b783          	ld	a5,-1380(a5) # 8000bb90 <_GLOBAL_OFFSET_TABLE_+0x40>
    800030fc:	0007b483          	ld	s1,0(a5)
        if (!running) return -1;
    80003100:	04048263          	beqz	s1,80003144 <_ZN10KSemaphore6wait_nEj+0x8c>
        waitError = value;
    80003104:	060489a3          	sb	zero,115(s1)
        if (block(n) < 0) return -1;
    80003108:	00000097          	auipc	ra,0x0
    8000310c:	df8080e7          	jalr	-520(ra) # 80002f00 <_ZN10KSemaphore5blockEj>
    80003110:	02054e63          	bltz	a0,8000314c <_ZN10KSemaphore6wait_nEj+0x94>
        return waitError;
    80003114:	0734c783          	lbu	a5,115(s1)
        if (running->getWaitError()) return -1;
    80003118:	02079e63          	bnez	a5,80003154 <_ZN10KSemaphore6wait_nEj+0x9c>
    return 0;
    8000311c:	00000513          	li	a0,0

}
    80003120:	01813083          	ld	ra,24(sp)
    80003124:	01013403          	ld	s0,16(sp)
    80003128:	00813483          	ld	s1,8(sp)
    8000312c:	02010113          	addi	sp,sp,32
    80003130:	00008067          	ret
    if (closed) return -1;
    80003134:	fff00513          	li	a0,-1
    80003138:	00008067          	ret
    if (n == 0) return -1;
    8000313c:	fff00513          	li	a0,-1
}
    80003140:	00008067          	ret
        if (!running) return -1;
    80003144:	fff00513          	li	a0,-1
    80003148:	fd9ff06f          	j	80003120 <_ZN10KSemaphore6wait_nEj+0x68>
        if (block(n) < 0) return -1;
    8000314c:	fff00513          	li	a0,-1
    80003150:	fd1ff06f          	j	80003120 <_ZN10KSemaphore6wait_nEj+0x68>
        if (running->getWaitError()) return -1;
    80003154:	fff00513          	li	a0,-1
    80003158:	fc9ff06f          	j	80003120 <_ZN10KSemaphore6wait_nEj+0x68>

000000008000315c <_ZN10KSemaphore4waitEv>:
{
    8000315c:	ff010113          	addi	sp,sp,-16
    80003160:	00113423          	sd	ra,8(sp)
    80003164:	00813023          	sd	s0,0(sp)
    80003168:	01010413          	addi	s0,sp,16
    return wait_n(1);
    8000316c:	00100593          	li	a1,1
    80003170:	00000097          	auipc	ra,0x0
    80003174:	f48080e7          	jalr	-184(ra) # 800030b8 <_ZN10KSemaphore6wait_nEj>
}
    80003178:	00813083          	ld	ra,8(sp)
    8000317c:	00013403          	ld	s0,0(sp)
    80003180:	01010113          	addi	sp,sp,16
    80003184:	00008067          	ret

0000000080003188 <_ZN10KSemaphore8signal_nEj>:

int KSemaphore::signal_n(unsigned n)
{
    if (closed) return -1;
    80003188:	00454783          	lbu	a5,4(a0)
    8000318c:	06079063          	bnez	a5,800031ec <_ZN10KSemaphore8signal_nEj+0x64>
{
    80003190:	fe010113          	addi	sp,sp,-32
    80003194:	00113c23          	sd	ra,24(sp)
    80003198:	00813823          	sd	s0,16(sp)
    8000319c:	00913423          	sd	s1,8(sp)
    800031a0:	02010413          	addi	s0,sp,32
    800031a4:	00050493          	mv	s1,a0
    if (n == 0) return -1;
    800031a8:	04058663          	beqz	a1,800031f4 <_ZN10KSemaphore8signal_nEj+0x6c>

    value += (int)n;
    800031ac:	00052783          	lw	a5,0(a0)
    800031b0:	00b785bb          	addw	a1,a5,a1
    800031b4:	00b52023          	sw	a1,0(a0)

    while (head && value >= (int)head->requested)
    800031b8:	0084b703          	ld	a4,8(s1)
    800031bc:	04070063          	beqz	a4,800031fc <_ZN10KSemaphore8signal_nEj+0x74>
    800031c0:	0004a783          	lw	a5,0(s1)
    800031c4:	00872703          	lw	a4,8(a4)
    800031c8:	04e7c663          	blt	a5,a4,80003214 <_ZN10KSemaphore8signal_nEj+0x8c>
    {
        value -= (int)head->requested;
    800031cc:	40e787bb          	subw	a5,a5,a4
    800031d0:	00f4a023          	sw	a5,0(s1)

        if (unblock() == nullptr) return -1;
    800031d4:	00048513          	mv	a0,s1
    800031d8:	00000097          	auipc	ra,0x0
    800031dc:	de0080e7          	jalr	-544(ra) # 80002fb8 <_ZN10KSemaphore7unblockEv>
    800031e0:	fc051ce3          	bnez	a0,800031b8 <_ZN10KSemaphore8signal_nEj+0x30>
    800031e4:	fff00513          	li	a0,-1
    800031e8:	0180006f          	j	80003200 <_ZN10KSemaphore8signal_nEj+0x78>
    if (closed) return -1;
    800031ec:	fff00513          	li	a0,-1
    }

    return 0;
}
    800031f0:	00008067          	ret
    if (n == 0) return -1;
    800031f4:	fff00513          	li	a0,-1
    800031f8:	0080006f          	j	80003200 <_ZN10KSemaphore8signal_nEj+0x78>
    return 0;
    800031fc:	00000513          	li	a0,0
}
    80003200:	01813083          	ld	ra,24(sp)
    80003204:	01013403          	ld	s0,16(sp)
    80003208:	00813483          	ld	s1,8(sp)
    8000320c:	02010113          	addi	sp,sp,32
    80003210:	00008067          	ret
    return 0;
    80003214:	00000513          	li	a0,0
    80003218:	fe9ff06f          	j	80003200 <_ZN10KSemaphore8signal_nEj+0x78>

000000008000321c <_ZN10KSemaphore6signalEv>:
{
    8000321c:	ff010113          	addi	sp,sp,-16
    80003220:	00113423          	sd	ra,8(sp)
    80003224:	00813023          	sd	s0,0(sp)
    80003228:	01010413          	addi	s0,sp,16
    return signal_n(1);
    8000322c:	00100593          	li	a1,1
    80003230:	00000097          	auipc	ra,0x0
    80003234:	f58080e7          	jalr	-168(ra) # 80003188 <_ZN10KSemaphore8signal_nEj>
}
    80003238:	00813083          	ld	ra,8(sp)
    8000323c:	00013403          	ld	s0,0(sp)
    80003240:	01010113          	addi	sp,sp,16
    80003244:	00008067          	ret

0000000080003248 <_ZL16producerKeyboardPv>:
    sem_t wait;
};

static volatile int threadEnd = 0;

static void producerKeyboard(void *arg) {
    80003248:	fe010113          	addi	sp,sp,-32
    8000324c:	00113c23          	sd	ra,24(sp)
    80003250:	00813823          	sd	s0,16(sp)
    80003254:	00913423          	sd	s1,8(sp)
    80003258:	01213023          	sd	s2,0(sp)
    8000325c:	02010413          	addi	s0,sp,32
    80003260:	00050493          	mv	s1,a0
    struct thread_data *data = (struct thread_data *) arg;

    int key;
    int i = 0;
    80003264:	00000913          	li	s2,0
    80003268:	00c0006f          	j	80003274 <_ZL16producerKeyboardPv+0x2c>
    while ((key = getc()) != 0x1b) {
        data->buffer->put(key);
        i++;

        if (i % (10 * data->id) == 0) {
            thread_dispatch();
    8000326c:	ffffe097          	auipc	ra,0xffffe
    80003270:	4b8080e7          	jalr	1208(ra) # 80001724 <_Z15thread_dispatchv>
    while ((key = getc()) != 0x1b) {
    80003274:	ffffe097          	auipc	ra,0xffffe
    80003278:	6c4080e7          	jalr	1732(ra) # 80001938 <_Z4getcv>
    8000327c:	0005059b          	sext.w	a1,a0
    80003280:	01b00793          	li	a5,27
    80003284:	02f58a63          	beq	a1,a5,800032b8 <_ZL16producerKeyboardPv+0x70>
        data->buffer->put(key);
    80003288:	0084b503          	ld	a0,8(s1)
    8000328c:	00003097          	auipc	ra,0x3
    80003290:	400080e7          	jalr	1024(ra) # 8000668c <_ZN6Buffer3putEi>
        i++;
    80003294:	0019071b          	addiw	a4,s2,1
    80003298:	0007091b          	sext.w	s2,a4
        if (i % (10 * data->id) == 0) {
    8000329c:	0004a683          	lw	a3,0(s1)
    800032a0:	0026979b          	slliw	a5,a3,0x2
    800032a4:	00d787bb          	addw	a5,a5,a3
    800032a8:	0017979b          	slliw	a5,a5,0x1
    800032ac:	02f767bb          	remw	a5,a4,a5
    800032b0:	fc0792e3          	bnez	a5,80003274 <_ZL16producerKeyboardPv+0x2c>
    800032b4:	fb9ff06f          	j	8000326c <_ZL16producerKeyboardPv+0x24>
        }
    }

    threadEnd = 1;
    800032b8:	00100793          	li	a5,1
    800032bc:	00009717          	auipc	a4,0x9
    800032c0:	bef72223          	sw	a5,-1052(a4) # 8000bea0 <_ZL9threadEnd>
    data->buffer->put('!');
    800032c4:	02100593          	li	a1,33
    800032c8:	0084b503          	ld	a0,8(s1)
    800032cc:	00003097          	auipc	ra,0x3
    800032d0:	3c0080e7          	jalr	960(ra) # 8000668c <_ZN6Buffer3putEi>

    sem_signal(data->wait);
    800032d4:	0104b503          	ld	a0,16(s1)
    800032d8:	ffffe097          	auipc	ra,0xffffe
    800032dc:	540080e7          	jalr	1344(ra) # 80001818 <_Z10sem_signalP4_sem>
}
    800032e0:	01813083          	ld	ra,24(sp)
    800032e4:	01013403          	ld	s0,16(sp)
    800032e8:	00813483          	ld	s1,8(sp)
    800032ec:	00013903          	ld	s2,0(sp)
    800032f0:	02010113          	addi	sp,sp,32
    800032f4:	00008067          	ret

00000000800032f8 <_ZL8producerPv>:

static void producer(void *arg) {
    800032f8:	fe010113          	addi	sp,sp,-32
    800032fc:	00113c23          	sd	ra,24(sp)
    80003300:	00813823          	sd	s0,16(sp)
    80003304:	00913423          	sd	s1,8(sp)
    80003308:	01213023          	sd	s2,0(sp)
    8000330c:	02010413          	addi	s0,sp,32
    80003310:	00050493          	mv	s1,a0
    struct thread_data *data = (struct thread_data *) arg;

    int i = 0;
    80003314:	00000913          	li	s2,0
    80003318:	00c0006f          	j	80003324 <_ZL8producerPv+0x2c>
    while (!threadEnd) {
        data->buffer->put(data->id + '0');
        i++;

        if (i % (10 * data->id) == 0) {
            thread_dispatch();
    8000331c:	ffffe097          	auipc	ra,0xffffe
    80003320:	408080e7          	jalr	1032(ra) # 80001724 <_Z15thread_dispatchv>
    while (!threadEnd) {
    80003324:	00009797          	auipc	a5,0x9
    80003328:	b7c7a783          	lw	a5,-1156(a5) # 8000bea0 <_ZL9threadEnd>
    8000332c:	02079e63          	bnez	a5,80003368 <_ZL8producerPv+0x70>
        data->buffer->put(data->id + '0');
    80003330:	0004a583          	lw	a1,0(s1)
    80003334:	0305859b          	addiw	a1,a1,48
    80003338:	0084b503          	ld	a0,8(s1)
    8000333c:	00003097          	auipc	ra,0x3
    80003340:	350080e7          	jalr	848(ra) # 8000668c <_ZN6Buffer3putEi>
        i++;
    80003344:	0019071b          	addiw	a4,s2,1
    80003348:	0007091b          	sext.w	s2,a4
        if (i % (10 * data->id) == 0) {
    8000334c:	0004a683          	lw	a3,0(s1)
    80003350:	0026979b          	slliw	a5,a3,0x2
    80003354:	00d787bb          	addw	a5,a5,a3
    80003358:	0017979b          	slliw	a5,a5,0x1
    8000335c:	02f767bb          	remw	a5,a4,a5
    80003360:	fc0792e3          	bnez	a5,80003324 <_ZL8producerPv+0x2c>
    80003364:	fb9ff06f          	j	8000331c <_ZL8producerPv+0x24>
        }
    }

    sem_signal(data->wait);
    80003368:	0104b503          	ld	a0,16(s1)
    8000336c:	ffffe097          	auipc	ra,0xffffe
    80003370:	4ac080e7          	jalr	1196(ra) # 80001818 <_Z10sem_signalP4_sem>
}
    80003374:	01813083          	ld	ra,24(sp)
    80003378:	01013403          	ld	s0,16(sp)
    8000337c:	00813483          	ld	s1,8(sp)
    80003380:	00013903          	ld	s2,0(sp)
    80003384:	02010113          	addi	sp,sp,32
    80003388:	00008067          	ret

000000008000338c <_ZL8consumerPv>:

static void consumer(void *arg) {
    8000338c:	fd010113          	addi	sp,sp,-48
    80003390:	02113423          	sd	ra,40(sp)
    80003394:	02813023          	sd	s0,32(sp)
    80003398:	00913c23          	sd	s1,24(sp)
    8000339c:	01213823          	sd	s2,16(sp)
    800033a0:	01313423          	sd	s3,8(sp)
    800033a4:	03010413          	addi	s0,sp,48
    800033a8:	00050913          	mv	s2,a0
    struct thread_data *data = (struct thread_data *) arg;

    int i = 0;
    800033ac:	00000993          	li	s3,0
    800033b0:	01c0006f          	j	800033cc <_ZL8consumerPv+0x40>
        i++;

        putc(key);

        if (i % (5 * data->id) == 0) {
            thread_dispatch();
    800033b4:	ffffe097          	auipc	ra,0xffffe
    800033b8:	370080e7          	jalr	880(ra) # 80001724 <_Z15thread_dispatchv>
    800033bc:	0500006f          	j	8000340c <_ZL8consumerPv+0x80>
        }

        if (i % 80 == 0) {
            putc('\n');
    800033c0:	00a00513          	li	a0,10
    800033c4:	ffffe097          	auipc	ra,0xffffe
    800033c8:	550080e7          	jalr	1360(ra) # 80001914 <_Z4putcc>
    while (!threadEnd) {
    800033cc:	00009797          	auipc	a5,0x9
    800033d0:	ad47a783          	lw	a5,-1324(a5) # 8000bea0 <_ZL9threadEnd>
    800033d4:	06079063          	bnez	a5,80003434 <_ZL8consumerPv+0xa8>
        int key = data->buffer->get();
    800033d8:	00893503          	ld	a0,8(s2)
    800033dc:	00003097          	auipc	ra,0x3
    800033e0:	340080e7          	jalr	832(ra) # 8000671c <_ZN6Buffer3getEv>
        i++;
    800033e4:	0019849b          	addiw	s1,s3,1
    800033e8:	0004899b          	sext.w	s3,s1
        putc(key);
    800033ec:	0ff57513          	andi	a0,a0,255
    800033f0:	ffffe097          	auipc	ra,0xffffe
    800033f4:	524080e7          	jalr	1316(ra) # 80001914 <_Z4putcc>
        if (i % (5 * data->id) == 0) {
    800033f8:	00092703          	lw	a4,0(s2)
    800033fc:	0027179b          	slliw	a5,a4,0x2
    80003400:	00e787bb          	addw	a5,a5,a4
    80003404:	02f4e7bb          	remw	a5,s1,a5
    80003408:	fa0786e3          	beqz	a5,800033b4 <_ZL8consumerPv+0x28>
        if (i % 80 == 0) {
    8000340c:	05000793          	li	a5,80
    80003410:	02f4e4bb          	remw	s1,s1,a5
    80003414:	fa049ce3          	bnez	s1,800033cc <_ZL8consumerPv+0x40>
    80003418:	fa9ff06f          	j	800033c0 <_ZL8consumerPv+0x34>
        }
    }

    while (data->buffer->getCnt() > 0) {
        int key = data->buffer->get();
    8000341c:	00893503          	ld	a0,8(s2)
    80003420:	00003097          	auipc	ra,0x3
    80003424:	2fc080e7          	jalr	764(ra) # 8000671c <_ZN6Buffer3getEv>
        putc(key);
    80003428:	0ff57513          	andi	a0,a0,255
    8000342c:	ffffe097          	auipc	ra,0xffffe
    80003430:	4e8080e7          	jalr	1256(ra) # 80001914 <_Z4putcc>
    while (data->buffer->getCnt() > 0) {
    80003434:	00893503          	ld	a0,8(s2)
    80003438:	00003097          	auipc	ra,0x3
    8000343c:	370080e7          	jalr	880(ra) # 800067a8 <_ZN6Buffer6getCntEv>
    80003440:	fca04ee3          	bgtz	a0,8000341c <_ZL8consumerPv+0x90>
    }

    sem_signal(data->wait);
    80003444:	01093503          	ld	a0,16(s2)
    80003448:	ffffe097          	auipc	ra,0xffffe
    8000344c:	3d0080e7          	jalr	976(ra) # 80001818 <_Z10sem_signalP4_sem>
}
    80003450:	02813083          	ld	ra,40(sp)
    80003454:	02013403          	ld	s0,32(sp)
    80003458:	01813483          	ld	s1,24(sp)
    8000345c:	01013903          	ld	s2,16(sp)
    80003460:	00813983          	ld	s3,8(sp)
    80003464:	03010113          	addi	sp,sp,48
    80003468:	00008067          	ret

000000008000346c <_Z22producerConsumer_C_APIv>:

void producerConsumer_C_API() {
    8000346c:	f9010113          	addi	sp,sp,-112
    80003470:	06113423          	sd	ra,104(sp)
    80003474:	06813023          	sd	s0,96(sp)
    80003478:	04913c23          	sd	s1,88(sp)
    8000347c:	05213823          	sd	s2,80(sp)
    80003480:	05313423          	sd	s3,72(sp)
    80003484:	05413023          	sd	s4,64(sp)
    80003488:	03513c23          	sd	s5,56(sp)
    8000348c:	03613823          	sd	s6,48(sp)
    80003490:	07010413          	addi	s0,sp,112
        sem_wait(waitForAll);
    }

    sem_close(waitForAll);

    delete buffer;
    80003494:	00010b13          	mv	s6,sp
    printString("Unesite broj proizvodjaca?\n");
    80003498:	00006517          	auipc	a0,0x6
    8000349c:	c9850513          	addi	a0,a0,-872 # 80009130 <CONSOLE_STATUS+0x120>
    800034a0:	00002097          	auipc	ra,0x2
    800034a4:	220080e7          	jalr	544(ra) # 800056c0 <_Z11printStringPKc>
    getString(input, 30);
    800034a8:	01e00593          	li	a1,30
    800034ac:	fa040493          	addi	s1,s0,-96
    800034b0:	00048513          	mv	a0,s1
    800034b4:	00002097          	auipc	ra,0x2
    800034b8:	294080e7          	jalr	660(ra) # 80005748 <_Z9getStringPci>
    threadNum = stringToInt(input);
    800034bc:	00048513          	mv	a0,s1
    800034c0:	00002097          	auipc	ra,0x2
    800034c4:	360080e7          	jalr	864(ra) # 80005820 <_Z11stringToIntPKc>
    800034c8:	00050913          	mv	s2,a0
    printString("Unesite velicinu bafera?\n");
    800034cc:	00006517          	auipc	a0,0x6
    800034d0:	c8450513          	addi	a0,a0,-892 # 80009150 <CONSOLE_STATUS+0x140>
    800034d4:	00002097          	auipc	ra,0x2
    800034d8:	1ec080e7          	jalr	492(ra) # 800056c0 <_Z11printStringPKc>
    getString(input, 30);
    800034dc:	01e00593          	li	a1,30
    800034e0:	00048513          	mv	a0,s1
    800034e4:	00002097          	auipc	ra,0x2
    800034e8:	264080e7          	jalr	612(ra) # 80005748 <_Z9getStringPci>
    n = stringToInt(input);
    800034ec:	00048513          	mv	a0,s1
    800034f0:	00002097          	auipc	ra,0x2
    800034f4:	330080e7          	jalr	816(ra) # 80005820 <_Z11stringToIntPKc>
    800034f8:	00050493          	mv	s1,a0
    printString("Broj proizvodjaca "); printInt(threadNum);
    800034fc:	00006517          	auipc	a0,0x6
    80003500:	c7450513          	addi	a0,a0,-908 # 80009170 <CONSOLE_STATUS+0x160>
    80003504:	00002097          	auipc	ra,0x2
    80003508:	1bc080e7          	jalr	444(ra) # 800056c0 <_Z11printStringPKc>
    8000350c:	00000613          	li	a2,0
    80003510:	00a00593          	li	a1,10
    80003514:	00090513          	mv	a0,s2
    80003518:	00002097          	auipc	ra,0x2
    8000351c:	358080e7          	jalr	856(ra) # 80005870 <_Z8printIntiii>
    printString(" i velicina bafera "); printInt(n);
    80003520:	00006517          	auipc	a0,0x6
    80003524:	c6850513          	addi	a0,a0,-920 # 80009188 <CONSOLE_STATUS+0x178>
    80003528:	00002097          	auipc	ra,0x2
    8000352c:	198080e7          	jalr	408(ra) # 800056c0 <_Z11printStringPKc>
    80003530:	00000613          	li	a2,0
    80003534:	00a00593          	li	a1,10
    80003538:	00048513          	mv	a0,s1
    8000353c:	00002097          	auipc	ra,0x2
    80003540:	334080e7          	jalr	820(ra) # 80005870 <_Z8printIntiii>
    printString(".\n");
    80003544:	00006517          	auipc	a0,0x6
    80003548:	c5c50513          	addi	a0,a0,-932 # 800091a0 <CONSOLE_STATUS+0x190>
    8000354c:	00002097          	auipc	ra,0x2
    80003550:	174080e7          	jalr	372(ra) # 800056c0 <_Z11printStringPKc>
    if(threadNum > n) {
    80003554:	0324c463          	blt	s1,s2,8000357c <_Z22producerConsumer_C_APIv+0x110>
    } else if (threadNum < 1) {
    80003558:	03205c63          	blez	s2,80003590 <_Z22producerConsumer_C_APIv+0x124>
    Buffer *buffer = new Buffer(n);
    8000355c:	03800513          	li	a0,56
    80003560:	fffff097          	auipc	ra,0xfffff
    80003564:	be4080e7          	jalr	-1052(ra) # 80002144 <_Znwm>
    80003568:	00050a13          	mv	s4,a0
    8000356c:	00048593          	mv	a1,s1
    80003570:	00003097          	auipc	ra,0x3
    80003574:	080080e7          	jalr	128(ra) # 800065f0 <_ZN6BufferC1Ei>
    80003578:	0300006f          	j	800035a8 <_Z22producerConsumer_C_APIv+0x13c>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    8000357c:	00006517          	auipc	a0,0x6
    80003580:	c2c50513          	addi	a0,a0,-980 # 800091a8 <CONSOLE_STATUS+0x198>
    80003584:	00002097          	auipc	ra,0x2
    80003588:	13c080e7          	jalr	316(ra) # 800056c0 <_Z11printStringPKc>
        return;
    8000358c:	0140006f          	j	800035a0 <_Z22producerConsumer_C_APIv+0x134>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    80003590:	00006517          	auipc	a0,0x6
    80003594:	c5850513          	addi	a0,a0,-936 # 800091e8 <CONSOLE_STATUS+0x1d8>
    80003598:	00002097          	auipc	ra,0x2
    8000359c:	128080e7          	jalr	296(ra) # 800056c0 <_Z11printStringPKc>
        return;
    800035a0:	000b0113          	mv	sp,s6
    800035a4:	1500006f          	j	800036f4 <_Z22producerConsumer_C_APIv+0x288>
    sem_open(&waitForAll, 0);
    800035a8:	00000593          	li	a1,0
    800035ac:	00009517          	auipc	a0,0x9
    800035b0:	8fc50513          	addi	a0,a0,-1796 # 8000bea8 <_ZL10waitForAll>
    800035b4:	ffffe097          	auipc	ra,0xffffe
    800035b8:	1b4080e7          	jalr	436(ra) # 80001768 <_Z8sem_openPP4_semj>
    thread_t threads[threadNum];
    800035bc:	00391793          	slli	a5,s2,0x3
    800035c0:	00f78793          	addi	a5,a5,15
    800035c4:	ff07f793          	andi	a5,a5,-16
    800035c8:	40f10133          	sub	sp,sp,a5
    800035cc:	00010a93          	mv	s5,sp
    struct thread_data data[threadNum + 1];
    800035d0:	0019071b          	addiw	a4,s2,1
    800035d4:	00171793          	slli	a5,a4,0x1
    800035d8:	00e787b3          	add	a5,a5,a4
    800035dc:	00379793          	slli	a5,a5,0x3
    800035e0:	00f78793          	addi	a5,a5,15
    800035e4:	ff07f793          	andi	a5,a5,-16
    800035e8:	40f10133          	sub	sp,sp,a5
    800035ec:	00010993          	mv	s3,sp
    data[threadNum].id = threadNum;
    800035f0:	00191613          	slli	a2,s2,0x1
    800035f4:	012607b3          	add	a5,a2,s2
    800035f8:	00379793          	slli	a5,a5,0x3
    800035fc:	00f987b3          	add	a5,s3,a5
    80003600:	0127a023          	sw	s2,0(a5)
    data[threadNum].buffer = buffer;
    80003604:	0147b423          	sd	s4,8(a5)
    data[threadNum].wait = waitForAll;
    80003608:	00009717          	auipc	a4,0x9
    8000360c:	8a073703          	ld	a4,-1888(a4) # 8000bea8 <_ZL10waitForAll>
    80003610:	00e7b823          	sd	a4,16(a5)
    thread_create(&consumerThread, consumer, data + threadNum);
    80003614:	00078613          	mv	a2,a5
    80003618:	00000597          	auipc	a1,0x0
    8000361c:	d7458593          	addi	a1,a1,-652 # 8000338c <_ZL8consumerPv>
    80003620:	f9840513          	addi	a0,s0,-104
    80003624:	ffffe097          	auipc	ra,0xffffe
    80003628:	048080e7          	jalr	72(ra) # 8000166c <_Z13thread_createPP7_threadPFvPvES2_>
    for (int i = 0; i < threadNum; i++) {
    8000362c:	00000493          	li	s1,0
    80003630:	0280006f          	j	80003658 <_Z22producerConsumer_C_APIv+0x1ec>
        thread_create(threads + i,
    80003634:	00000597          	auipc	a1,0x0
    80003638:	c1458593          	addi	a1,a1,-1004 # 80003248 <_ZL16producerKeyboardPv>
                      data + i);
    8000363c:	00179613          	slli	a2,a5,0x1
    80003640:	00f60633          	add	a2,a2,a5
    80003644:	00361613          	slli	a2,a2,0x3
        thread_create(threads + i,
    80003648:	00c98633          	add	a2,s3,a2
    8000364c:	ffffe097          	auipc	ra,0xffffe
    80003650:	020080e7          	jalr	32(ra) # 8000166c <_Z13thread_createPP7_threadPFvPvES2_>
    for (int i = 0; i < threadNum; i++) {
    80003654:	0014849b          	addiw	s1,s1,1
    80003658:	0524d263          	bge	s1,s2,8000369c <_Z22producerConsumer_C_APIv+0x230>
        data[i].id = i;
    8000365c:	00149793          	slli	a5,s1,0x1
    80003660:	009787b3          	add	a5,a5,s1
    80003664:	00379793          	slli	a5,a5,0x3
    80003668:	00f987b3          	add	a5,s3,a5
    8000366c:	0097a023          	sw	s1,0(a5)
        data[i].buffer = buffer;
    80003670:	0147b423          	sd	s4,8(a5)
        data[i].wait = waitForAll;
    80003674:	00009717          	auipc	a4,0x9
    80003678:	83473703          	ld	a4,-1996(a4) # 8000bea8 <_ZL10waitForAll>
    8000367c:	00e7b823          	sd	a4,16(a5)
        thread_create(threads + i,
    80003680:	00048793          	mv	a5,s1
    80003684:	00349513          	slli	a0,s1,0x3
    80003688:	00aa8533          	add	a0,s5,a0
    8000368c:	fa9054e3          	blez	s1,80003634 <_Z22producerConsumer_C_APIv+0x1c8>
    80003690:	00000597          	auipc	a1,0x0
    80003694:	c6858593          	addi	a1,a1,-920 # 800032f8 <_ZL8producerPv>
    80003698:	fa5ff06f          	j	8000363c <_Z22producerConsumer_C_APIv+0x1d0>
    thread_dispatch();
    8000369c:	ffffe097          	auipc	ra,0xffffe
    800036a0:	088080e7          	jalr	136(ra) # 80001724 <_Z15thread_dispatchv>
    for (int i = 0; i <= threadNum; i++) {
    800036a4:	00000493          	li	s1,0
    800036a8:	00994e63          	blt	s2,s1,800036c4 <_Z22producerConsumer_C_APIv+0x258>
        sem_wait(waitForAll);
    800036ac:	00008517          	auipc	a0,0x8
    800036b0:	7fc53503          	ld	a0,2044(a0) # 8000bea8 <_ZL10waitForAll>
    800036b4:	ffffe097          	auipc	ra,0xffffe
    800036b8:	130080e7          	jalr	304(ra) # 800017e4 <_Z8sem_waitP4_sem>
    for (int i = 0; i <= threadNum; i++) {
    800036bc:	0014849b          	addiw	s1,s1,1
    800036c0:	fe9ff06f          	j	800036a8 <_Z22producerConsumer_C_APIv+0x23c>
    sem_close(waitForAll);
    800036c4:	00008517          	auipc	a0,0x8
    800036c8:	7e453503          	ld	a0,2020(a0) # 8000bea8 <_ZL10waitForAll>
    800036cc:	ffffe097          	auipc	ra,0xffffe
    800036d0:	0e4080e7          	jalr	228(ra) # 800017b0 <_Z9sem_closeP4_sem>
    delete buffer;
    800036d4:	000a0e63          	beqz	s4,800036f0 <_Z22producerConsumer_C_APIv+0x284>
    800036d8:	000a0513          	mv	a0,s4
    800036dc:	00003097          	auipc	ra,0x3
    800036e0:	154080e7          	jalr	340(ra) # 80006830 <_ZN6BufferD1Ev>
    800036e4:	000a0513          	mv	a0,s4
    800036e8:	fffff097          	auipc	ra,0xfffff
    800036ec:	a84080e7          	jalr	-1404(ra) # 8000216c <_ZdlPv>
    800036f0:	000b0113          	mv	sp,s6

}
    800036f4:	f9040113          	addi	sp,s0,-112
    800036f8:	06813083          	ld	ra,104(sp)
    800036fc:	06013403          	ld	s0,96(sp)
    80003700:	05813483          	ld	s1,88(sp)
    80003704:	05013903          	ld	s2,80(sp)
    80003708:	04813983          	ld	s3,72(sp)
    8000370c:	04013a03          	ld	s4,64(sp)
    80003710:	03813a83          	ld	s5,56(sp)
    80003714:	03013b03          	ld	s6,48(sp)
    80003718:	07010113          	addi	sp,sp,112
    8000371c:	00008067          	ret
    80003720:	00050493          	mv	s1,a0
    Buffer *buffer = new Buffer(n);
    80003724:	000a0513          	mv	a0,s4
    80003728:	fffff097          	auipc	ra,0xfffff
    8000372c:	a44080e7          	jalr	-1468(ra) # 8000216c <_ZdlPv>
    80003730:	00048513          	mv	a0,s1
    80003734:	0000a097          	auipc	ra,0xa
    80003738:	884080e7          	jalr	-1916(ra) # 8000cfb8 <_Unwind_Resume>

000000008000373c <_ZL9fibonaccim>:
static volatile bool finishedA = false;
static volatile bool finishedB = false;
static volatile bool finishedC = false;
static volatile bool finishedD = false;

static uint64 fibonacci(uint64 n) {
    8000373c:	fe010113          	addi	sp,sp,-32
    80003740:	00113c23          	sd	ra,24(sp)
    80003744:	00813823          	sd	s0,16(sp)
    80003748:	00913423          	sd	s1,8(sp)
    8000374c:	01213023          	sd	s2,0(sp)
    80003750:	02010413          	addi	s0,sp,32
    80003754:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    80003758:	00100793          	li	a5,1
    8000375c:	02a7f863          	bgeu	a5,a0,8000378c <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { thread_dispatch(); }
    80003760:	00a00793          	li	a5,10
    80003764:	02f577b3          	remu	a5,a0,a5
    80003768:	02078e63          	beqz	a5,800037a4 <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    8000376c:	fff48513          	addi	a0,s1,-1
    80003770:	00000097          	auipc	ra,0x0
    80003774:	fcc080e7          	jalr	-52(ra) # 8000373c <_ZL9fibonaccim>
    80003778:	00050913          	mv	s2,a0
    8000377c:	ffe48513          	addi	a0,s1,-2
    80003780:	00000097          	auipc	ra,0x0
    80003784:	fbc080e7          	jalr	-68(ra) # 8000373c <_ZL9fibonaccim>
    80003788:	00a90533          	add	a0,s2,a0
}
    8000378c:	01813083          	ld	ra,24(sp)
    80003790:	01013403          	ld	s0,16(sp)
    80003794:	00813483          	ld	s1,8(sp)
    80003798:	00013903          	ld	s2,0(sp)
    8000379c:	02010113          	addi	sp,sp,32
    800037a0:	00008067          	ret
    if (n % 10 == 0) { thread_dispatch(); }
    800037a4:	ffffe097          	auipc	ra,0xffffe
    800037a8:	f80080e7          	jalr	-128(ra) # 80001724 <_Z15thread_dispatchv>
    800037ac:	fc1ff06f          	j	8000376c <_ZL9fibonaccim+0x30>

00000000800037b0 <_ZN7WorkerA11workerBodyAEPv>:
    void run() override {
        workerBodyD(nullptr);
    }
};

void WorkerA::workerBodyA(void *arg) {
    800037b0:	fe010113          	addi	sp,sp,-32
    800037b4:	00113c23          	sd	ra,24(sp)
    800037b8:	00813823          	sd	s0,16(sp)
    800037bc:	00913423          	sd	s1,8(sp)
    800037c0:	01213023          	sd	s2,0(sp)
    800037c4:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++) {
    800037c8:	00000913          	li	s2,0
    800037cc:	0380006f          	j	80003804 <_ZN7WorkerA11workerBodyAEPv+0x54>
        printString("A: i="); printInt(i); printString("\n");
        for (uint64 j = 0; j < 10000; j++) {
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
            thread_dispatch();
    800037d0:	ffffe097          	auipc	ra,0xffffe
    800037d4:	f54080e7          	jalr	-172(ra) # 80001724 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    800037d8:	00148493          	addi	s1,s1,1
    800037dc:	000027b7          	lui	a5,0x2
    800037e0:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    800037e4:	0097ee63          	bltu	a5,s1,80003800 <_ZN7WorkerA11workerBodyAEPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    800037e8:	00000713          	li	a4,0
    800037ec:	000077b7          	lui	a5,0x7
    800037f0:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    800037f4:	fce7eee3          	bltu	a5,a4,800037d0 <_ZN7WorkerA11workerBodyAEPv+0x20>
    800037f8:	00170713          	addi	a4,a4,1
    800037fc:	ff1ff06f          	j	800037ec <_ZN7WorkerA11workerBodyAEPv+0x3c>
    for (uint64 i = 0; i < 10; i++) {
    80003800:	00190913          	addi	s2,s2,1
    80003804:	00900793          	li	a5,9
    80003808:	0527e063          	bltu	a5,s2,80003848 <_ZN7WorkerA11workerBodyAEPv+0x98>
        printString("A: i="); printInt(i); printString("\n");
    8000380c:	00006517          	auipc	a0,0x6
    80003810:	a0c50513          	addi	a0,a0,-1524 # 80009218 <CONSOLE_STATUS+0x208>
    80003814:	00002097          	auipc	ra,0x2
    80003818:	eac080e7          	jalr	-340(ra) # 800056c0 <_Z11printStringPKc>
    8000381c:	00000613          	li	a2,0
    80003820:	00a00593          	li	a1,10
    80003824:	0009051b          	sext.w	a0,s2
    80003828:	00002097          	auipc	ra,0x2
    8000382c:	048080e7          	jalr	72(ra) # 80005870 <_Z8printIntiii>
    80003830:	00006517          	auipc	a0,0x6
    80003834:	c3850513          	addi	a0,a0,-968 # 80009468 <CONSOLE_STATUS+0x458>
    80003838:	00002097          	auipc	ra,0x2
    8000383c:	e88080e7          	jalr	-376(ra) # 800056c0 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80003840:	00000493          	li	s1,0
    80003844:	f99ff06f          	j	800037dc <_ZN7WorkerA11workerBodyAEPv+0x2c>
        }
    }
    printString("A finished!\n");
    80003848:	00006517          	auipc	a0,0x6
    8000384c:	9d850513          	addi	a0,a0,-1576 # 80009220 <CONSOLE_STATUS+0x210>
    80003850:	00002097          	auipc	ra,0x2
    80003854:	e70080e7          	jalr	-400(ra) # 800056c0 <_Z11printStringPKc>
    finishedA = true;
    80003858:	00100793          	li	a5,1
    8000385c:	00008717          	auipc	a4,0x8
    80003860:	64f70a23          	sb	a5,1620(a4) # 8000beb0 <_ZL9finishedA>
}
    80003864:	01813083          	ld	ra,24(sp)
    80003868:	01013403          	ld	s0,16(sp)
    8000386c:	00813483          	ld	s1,8(sp)
    80003870:	00013903          	ld	s2,0(sp)
    80003874:	02010113          	addi	sp,sp,32
    80003878:	00008067          	ret

000000008000387c <_ZN7WorkerB11workerBodyBEPv>:

void WorkerB::workerBodyB(void *arg) {
    8000387c:	fe010113          	addi	sp,sp,-32
    80003880:	00113c23          	sd	ra,24(sp)
    80003884:	00813823          	sd	s0,16(sp)
    80003888:	00913423          	sd	s1,8(sp)
    8000388c:	01213023          	sd	s2,0(sp)
    80003890:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++) {
    80003894:	00000913          	li	s2,0
    80003898:	0380006f          	j	800038d0 <_ZN7WorkerB11workerBodyBEPv+0x54>
        printString("B: i="); printInt(i); printString("\n");
        for (uint64 j = 0; j < 10000; j++) {
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
            thread_dispatch();
    8000389c:	ffffe097          	auipc	ra,0xffffe
    800038a0:	e88080e7          	jalr	-376(ra) # 80001724 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    800038a4:	00148493          	addi	s1,s1,1
    800038a8:	000027b7          	lui	a5,0x2
    800038ac:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    800038b0:	0097ee63          	bltu	a5,s1,800038cc <_ZN7WorkerB11workerBodyBEPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    800038b4:	00000713          	li	a4,0
    800038b8:	000077b7          	lui	a5,0x7
    800038bc:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    800038c0:	fce7eee3          	bltu	a5,a4,8000389c <_ZN7WorkerB11workerBodyBEPv+0x20>
    800038c4:	00170713          	addi	a4,a4,1
    800038c8:	ff1ff06f          	j	800038b8 <_ZN7WorkerB11workerBodyBEPv+0x3c>
    for (uint64 i = 0; i < 16; i++) {
    800038cc:	00190913          	addi	s2,s2,1
    800038d0:	00f00793          	li	a5,15
    800038d4:	0527e063          	bltu	a5,s2,80003914 <_ZN7WorkerB11workerBodyBEPv+0x98>
        printString("B: i="); printInt(i); printString("\n");
    800038d8:	00006517          	auipc	a0,0x6
    800038dc:	95850513          	addi	a0,a0,-1704 # 80009230 <CONSOLE_STATUS+0x220>
    800038e0:	00002097          	auipc	ra,0x2
    800038e4:	de0080e7          	jalr	-544(ra) # 800056c0 <_Z11printStringPKc>
    800038e8:	00000613          	li	a2,0
    800038ec:	00a00593          	li	a1,10
    800038f0:	0009051b          	sext.w	a0,s2
    800038f4:	00002097          	auipc	ra,0x2
    800038f8:	f7c080e7          	jalr	-132(ra) # 80005870 <_Z8printIntiii>
    800038fc:	00006517          	auipc	a0,0x6
    80003900:	b6c50513          	addi	a0,a0,-1172 # 80009468 <CONSOLE_STATUS+0x458>
    80003904:	00002097          	auipc	ra,0x2
    80003908:	dbc080e7          	jalr	-580(ra) # 800056c0 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    8000390c:	00000493          	li	s1,0
    80003910:	f99ff06f          	j	800038a8 <_ZN7WorkerB11workerBodyBEPv+0x2c>
        }
    }
    printString("B finished!\n");
    80003914:	00006517          	auipc	a0,0x6
    80003918:	92450513          	addi	a0,a0,-1756 # 80009238 <CONSOLE_STATUS+0x228>
    8000391c:	00002097          	auipc	ra,0x2
    80003920:	da4080e7          	jalr	-604(ra) # 800056c0 <_Z11printStringPKc>
    finishedB = true;
    80003924:	00100793          	li	a5,1
    80003928:	00008717          	auipc	a4,0x8
    8000392c:	58f704a3          	sb	a5,1417(a4) # 8000beb1 <_ZL9finishedB>
    thread_dispatch();
    80003930:	ffffe097          	auipc	ra,0xffffe
    80003934:	df4080e7          	jalr	-524(ra) # 80001724 <_Z15thread_dispatchv>
}
    80003938:	01813083          	ld	ra,24(sp)
    8000393c:	01013403          	ld	s0,16(sp)
    80003940:	00813483          	ld	s1,8(sp)
    80003944:	00013903          	ld	s2,0(sp)
    80003948:	02010113          	addi	sp,sp,32
    8000394c:	00008067          	ret

0000000080003950 <_ZN7WorkerC11workerBodyCEPv>:

void WorkerC::workerBodyC(void *arg) {
    80003950:	fe010113          	addi	sp,sp,-32
    80003954:	00113c23          	sd	ra,24(sp)
    80003958:	00813823          	sd	s0,16(sp)
    8000395c:	00913423          	sd	s1,8(sp)
    80003960:	01213023          	sd	s2,0(sp)
    80003964:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    80003968:	00000493          	li	s1,0
    8000396c:	0400006f          	j	800039ac <_ZN7WorkerC11workerBodyCEPv+0x5c>
    for (; i < 3; i++) {
        printString("C: i="); printInt(i); printString("\n");
    80003970:	00006517          	auipc	a0,0x6
    80003974:	8d850513          	addi	a0,a0,-1832 # 80009248 <CONSOLE_STATUS+0x238>
    80003978:	00002097          	auipc	ra,0x2
    8000397c:	d48080e7          	jalr	-696(ra) # 800056c0 <_Z11printStringPKc>
    80003980:	00000613          	li	a2,0
    80003984:	00a00593          	li	a1,10
    80003988:	00048513          	mv	a0,s1
    8000398c:	00002097          	auipc	ra,0x2
    80003990:	ee4080e7          	jalr	-284(ra) # 80005870 <_Z8printIntiii>
    80003994:	00006517          	auipc	a0,0x6
    80003998:	ad450513          	addi	a0,a0,-1324 # 80009468 <CONSOLE_STATUS+0x458>
    8000399c:	00002097          	auipc	ra,0x2
    800039a0:	d24080e7          	jalr	-732(ra) # 800056c0 <_Z11printStringPKc>
    for (; i < 3; i++) {
    800039a4:	0014849b          	addiw	s1,s1,1
    800039a8:	0ff4f493          	andi	s1,s1,255
    800039ac:	00200793          	li	a5,2
    800039b0:	fc97f0e3          	bgeu	a5,s1,80003970 <_ZN7WorkerC11workerBodyCEPv+0x20>
    }

    printString("C: dispatch\n");
    800039b4:	00006517          	auipc	a0,0x6
    800039b8:	89c50513          	addi	a0,a0,-1892 # 80009250 <CONSOLE_STATUS+0x240>
    800039bc:	00002097          	auipc	ra,0x2
    800039c0:	d04080e7          	jalr	-764(ra) # 800056c0 <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    800039c4:	00700313          	li	t1,7
    thread_dispatch();
    800039c8:	ffffe097          	auipc	ra,0xffffe
    800039cc:	d5c080e7          	jalr	-676(ra) # 80001724 <_Z15thread_dispatchv>

    uint64 t1 = 0;
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    800039d0:	00030913          	mv	s2,t1

    printString("C: t1="); printInt(t1); printString("\n");
    800039d4:	00006517          	auipc	a0,0x6
    800039d8:	88c50513          	addi	a0,a0,-1908 # 80009260 <CONSOLE_STATUS+0x250>
    800039dc:	00002097          	auipc	ra,0x2
    800039e0:	ce4080e7          	jalr	-796(ra) # 800056c0 <_Z11printStringPKc>
    800039e4:	00000613          	li	a2,0
    800039e8:	00a00593          	li	a1,10
    800039ec:	0009051b          	sext.w	a0,s2
    800039f0:	00002097          	auipc	ra,0x2
    800039f4:	e80080e7          	jalr	-384(ra) # 80005870 <_Z8printIntiii>
    800039f8:	00006517          	auipc	a0,0x6
    800039fc:	a7050513          	addi	a0,a0,-1424 # 80009468 <CONSOLE_STATUS+0x458>
    80003a00:	00002097          	auipc	ra,0x2
    80003a04:	cc0080e7          	jalr	-832(ra) # 800056c0 <_Z11printStringPKc>

    uint64 result = fibonacci(12);
    80003a08:	00c00513          	li	a0,12
    80003a0c:	00000097          	auipc	ra,0x0
    80003a10:	d30080e7          	jalr	-720(ra) # 8000373c <_ZL9fibonaccim>
    80003a14:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    80003a18:	00006517          	auipc	a0,0x6
    80003a1c:	85050513          	addi	a0,a0,-1968 # 80009268 <CONSOLE_STATUS+0x258>
    80003a20:	00002097          	auipc	ra,0x2
    80003a24:	ca0080e7          	jalr	-864(ra) # 800056c0 <_Z11printStringPKc>
    80003a28:	00000613          	li	a2,0
    80003a2c:	00a00593          	li	a1,10
    80003a30:	0009051b          	sext.w	a0,s2
    80003a34:	00002097          	auipc	ra,0x2
    80003a38:	e3c080e7          	jalr	-452(ra) # 80005870 <_Z8printIntiii>
    80003a3c:	00006517          	auipc	a0,0x6
    80003a40:	a2c50513          	addi	a0,a0,-1492 # 80009468 <CONSOLE_STATUS+0x458>
    80003a44:	00002097          	auipc	ra,0x2
    80003a48:	c7c080e7          	jalr	-900(ra) # 800056c0 <_Z11printStringPKc>
    80003a4c:	0400006f          	j	80003a8c <_ZN7WorkerC11workerBodyCEPv+0x13c>

    for (; i < 6; i++) {
        printString("C: i="); printInt(i); printString("\n");
    80003a50:	00005517          	auipc	a0,0x5
    80003a54:	7f850513          	addi	a0,a0,2040 # 80009248 <CONSOLE_STATUS+0x238>
    80003a58:	00002097          	auipc	ra,0x2
    80003a5c:	c68080e7          	jalr	-920(ra) # 800056c0 <_Z11printStringPKc>
    80003a60:	00000613          	li	a2,0
    80003a64:	00a00593          	li	a1,10
    80003a68:	00048513          	mv	a0,s1
    80003a6c:	00002097          	auipc	ra,0x2
    80003a70:	e04080e7          	jalr	-508(ra) # 80005870 <_Z8printIntiii>
    80003a74:	00006517          	auipc	a0,0x6
    80003a78:	9f450513          	addi	a0,a0,-1548 # 80009468 <CONSOLE_STATUS+0x458>
    80003a7c:	00002097          	auipc	ra,0x2
    80003a80:	c44080e7          	jalr	-956(ra) # 800056c0 <_Z11printStringPKc>
    for (; i < 6; i++) {
    80003a84:	0014849b          	addiw	s1,s1,1
    80003a88:	0ff4f493          	andi	s1,s1,255
    80003a8c:	00500793          	li	a5,5
    80003a90:	fc97f0e3          	bgeu	a5,s1,80003a50 <_ZN7WorkerC11workerBodyCEPv+0x100>
    }

    printString("A finished!\n");
    80003a94:	00005517          	auipc	a0,0x5
    80003a98:	78c50513          	addi	a0,a0,1932 # 80009220 <CONSOLE_STATUS+0x210>
    80003a9c:	00002097          	auipc	ra,0x2
    80003aa0:	c24080e7          	jalr	-988(ra) # 800056c0 <_Z11printStringPKc>
    finishedC = true;
    80003aa4:	00100793          	li	a5,1
    80003aa8:	00008717          	auipc	a4,0x8
    80003aac:	40f70523          	sb	a5,1034(a4) # 8000beb2 <_ZL9finishedC>
    thread_dispatch();
    80003ab0:	ffffe097          	auipc	ra,0xffffe
    80003ab4:	c74080e7          	jalr	-908(ra) # 80001724 <_Z15thread_dispatchv>
}
    80003ab8:	01813083          	ld	ra,24(sp)
    80003abc:	01013403          	ld	s0,16(sp)
    80003ac0:	00813483          	ld	s1,8(sp)
    80003ac4:	00013903          	ld	s2,0(sp)
    80003ac8:	02010113          	addi	sp,sp,32
    80003acc:	00008067          	ret

0000000080003ad0 <_ZN7WorkerD11workerBodyDEPv>:

void WorkerD::workerBodyD(void* arg) {
    80003ad0:	fe010113          	addi	sp,sp,-32
    80003ad4:	00113c23          	sd	ra,24(sp)
    80003ad8:	00813823          	sd	s0,16(sp)
    80003adc:	00913423          	sd	s1,8(sp)
    80003ae0:	01213023          	sd	s2,0(sp)
    80003ae4:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    80003ae8:	00a00493          	li	s1,10
    80003aec:	0400006f          	j	80003b2c <_ZN7WorkerD11workerBodyDEPv+0x5c>
    for (; i < 13; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80003af0:	00005517          	auipc	a0,0x5
    80003af4:	78850513          	addi	a0,a0,1928 # 80009278 <CONSOLE_STATUS+0x268>
    80003af8:	00002097          	auipc	ra,0x2
    80003afc:	bc8080e7          	jalr	-1080(ra) # 800056c0 <_Z11printStringPKc>
    80003b00:	00000613          	li	a2,0
    80003b04:	00a00593          	li	a1,10
    80003b08:	00048513          	mv	a0,s1
    80003b0c:	00002097          	auipc	ra,0x2
    80003b10:	d64080e7          	jalr	-668(ra) # 80005870 <_Z8printIntiii>
    80003b14:	00006517          	auipc	a0,0x6
    80003b18:	95450513          	addi	a0,a0,-1708 # 80009468 <CONSOLE_STATUS+0x458>
    80003b1c:	00002097          	auipc	ra,0x2
    80003b20:	ba4080e7          	jalr	-1116(ra) # 800056c0 <_Z11printStringPKc>
    for (; i < 13; i++) {
    80003b24:	0014849b          	addiw	s1,s1,1
    80003b28:	0ff4f493          	andi	s1,s1,255
    80003b2c:	00c00793          	li	a5,12
    80003b30:	fc97f0e3          	bgeu	a5,s1,80003af0 <_ZN7WorkerD11workerBodyDEPv+0x20>
    }

    printString("D: dispatch\n");
    80003b34:	00005517          	auipc	a0,0x5
    80003b38:	74c50513          	addi	a0,a0,1868 # 80009280 <CONSOLE_STATUS+0x270>
    80003b3c:	00002097          	auipc	ra,0x2
    80003b40:	b84080e7          	jalr	-1148(ra) # 800056c0 <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    80003b44:	00500313          	li	t1,5
    thread_dispatch();
    80003b48:	ffffe097          	auipc	ra,0xffffe
    80003b4c:	bdc080e7          	jalr	-1060(ra) # 80001724 <_Z15thread_dispatchv>

    uint64 result = fibonacci(16);
    80003b50:	01000513          	li	a0,16
    80003b54:	00000097          	auipc	ra,0x0
    80003b58:	be8080e7          	jalr	-1048(ra) # 8000373c <_ZL9fibonaccim>
    80003b5c:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    80003b60:	00005517          	auipc	a0,0x5
    80003b64:	73050513          	addi	a0,a0,1840 # 80009290 <CONSOLE_STATUS+0x280>
    80003b68:	00002097          	auipc	ra,0x2
    80003b6c:	b58080e7          	jalr	-1192(ra) # 800056c0 <_Z11printStringPKc>
    80003b70:	00000613          	li	a2,0
    80003b74:	00a00593          	li	a1,10
    80003b78:	0009051b          	sext.w	a0,s2
    80003b7c:	00002097          	auipc	ra,0x2
    80003b80:	cf4080e7          	jalr	-780(ra) # 80005870 <_Z8printIntiii>
    80003b84:	00006517          	auipc	a0,0x6
    80003b88:	8e450513          	addi	a0,a0,-1820 # 80009468 <CONSOLE_STATUS+0x458>
    80003b8c:	00002097          	auipc	ra,0x2
    80003b90:	b34080e7          	jalr	-1228(ra) # 800056c0 <_Z11printStringPKc>
    80003b94:	0400006f          	j	80003bd4 <_ZN7WorkerD11workerBodyDEPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80003b98:	00005517          	auipc	a0,0x5
    80003b9c:	6e050513          	addi	a0,a0,1760 # 80009278 <CONSOLE_STATUS+0x268>
    80003ba0:	00002097          	auipc	ra,0x2
    80003ba4:	b20080e7          	jalr	-1248(ra) # 800056c0 <_Z11printStringPKc>
    80003ba8:	00000613          	li	a2,0
    80003bac:	00a00593          	li	a1,10
    80003bb0:	00048513          	mv	a0,s1
    80003bb4:	00002097          	auipc	ra,0x2
    80003bb8:	cbc080e7          	jalr	-836(ra) # 80005870 <_Z8printIntiii>
    80003bbc:	00006517          	auipc	a0,0x6
    80003bc0:	8ac50513          	addi	a0,a0,-1876 # 80009468 <CONSOLE_STATUS+0x458>
    80003bc4:	00002097          	auipc	ra,0x2
    80003bc8:	afc080e7          	jalr	-1284(ra) # 800056c0 <_Z11printStringPKc>
    for (; i < 16; i++) {
    80003bcc:	0014849b          	addiw	s1,s1,1
    80003bd0:	0ff4f493          	andi	s1,s1,255
    80003bd4:	00f00793          	li	a5,15
    80003bd8:	fc97f0e3          	bgeu	a5,s1,80003b98 <_ZN7WorkerD11workerBodyDEPv+0xc8>
    }

    printString("D finished!\n");
    80003bdc:	00005517          	auipc	a0,0x5
    80003be0:	6c450513          	addi	a0,a0,1732 # 800092a0 <CONSOLE_STATUS+0x290>
    80003be4:	00002097          	auipc	ra,0x2
    80003be8:	adc080e7          	jalr	-1316(ra) # 800056c0 <_Z11printStringPKc>
    finishedD = true;
    80003bec:	00100793          	li	a5,1
    80003bf0:	00008717          	auipc	a4,0x8
    80003bf4:	2cf701a3          	sb	a5,707(a4) # 8000beb3 <_ZL9finishedD>
    thread_dispatch();
    80003bf8:	ffffe097          	auipc	ra,0xffffe
    80003bfc:	b2c080e7          	jalr	-1236(ra) # 80001724 <_Z15thread_dispatchv>
}
    80003c00:	01813083          	ld	ra,24(sp)
    80003c04:	01013403          	ld	s0,16(sp)
    80003c08:	00813483          	ld	s1,8(sp)
    80003c0c:	00013903          	ld	s2,0(sp)
    80003c10:	02010113          	addi	sp,sp,32
    80003c14:	00008067          	ret

0000000080003c18 <_Z20Threads_CPP_API_testv>:


void Threads_CPP_API_test() {
    80003c18:	fc010113          	addi	sp,sp,-64
    80003c1c:	02113c23          	sd	ra,56(sp)
    80003c20:	02813823          	sd	s0,48(sp)
    80003c24:	02913423          	sd	s1,40(sp)
    80003c28:	03213023          	sd	s2,32(sp)
    80003c2c:	04010413          	addi	s0,sp,64
    Thread* threads[4];

    threads[0] = new WorkerA();
    80003c30:	02000513          	li	a0,32
    80003c34:	ffffe097          	auipc	ra,0xffffe
    80003c38:	510080e7          	jalr	1296(ra) # 80002144 <_Znwm>
    80003c3c:	00050493          	mv	s1,a0
    WorkerA():Thread() {}
    80003c40:	ffffe097          	auipc	ra,0xffffe
    80003c44:	63c080e7          	jalr	1596(ra) # 8000227c <_ZN6ThreadC1Ev>
    80003c48:	00008797          	auipc	a5,0x8
    80003c4c:	d7078793          	addi	a5,a5,-656 # 8000b9b8 <_ZTV7WorkerA+0x10>
    80003c50:	00f4b023          	sd	a5,0(s1)
    threads[0] = new WorkerA();
    80003c54:	fc943023          	sd	s1,-64(s0)
    printString("ThreadA created\n");
    80003c58:	00005517          	auipc	a0,0x5
    80003c5c:	65850513          	addi	a0,a0,1624 # 800092b0 <CONSOLE_STATUS+0x2a0>
    80003c60:	00002097          	auipc	ra,0x2
    80003c64:	a60080e7          	jalr	-1440(ra) # 800056c0 <_Z11printStringPKc>

    threads[1] = new WorkerB();
    80003c68:	02000513          	li	a0,32
    80003c6c:	ffffe097          	auipc	ra,0xffffe
    80003c70:	4d8080e7          	jalr	1240(ra) # 80002144 <_Znwm>
    80003c74:	00050493          	mv	s1,a0
    WorkerB():Thread() {}
    80003c78:	ffffe097          	auipc	ra,0xffffe
    80003c7c:	604080e7          	jalr	1540(ra) # 8000227c <_ZN6ThreadC1Ev>
    80003c80:	00008797          	auipc	a5,0x8
    80003c84:	d6078793          	addi	a5,a5,-672 # 8000b9e0 <_ZTV7WorkerB+0x10>
    80003c88:	00f4b023          	sd	a5,0(s1)
    threads[1] = new WorkerB();
    80003c8c:	fc943423          	sd	s1,-56(s0)
    printString("ThreadB created\n");
    80003c90:	00005517          	auipc	a0,0x5
    80003c94:	63850513          	addi	a0,a0,1592 # 800092c8 <CONSOLE_STATUS+0x2b8>
    80003c98:	00002097          	auipc	ra,0x2
    80003c9c:	a28080e7          	jalr	-1496(ra) # 800056c0 <_Z11printStringPKc>

    threads[2] = new WorkerC();
    80003ca0:	02000513          	li	a0,32
    80003ca4:	ffffe097          	auipc	ra,0xffffe
    80003ca8:	4a0080e7          	jalr	1184(ra) # 80002144 <_Znwm>
    80003cac:	00050493          	mv	s1,a0
    WorkerC():Thread() {}
    80003cb0:	ffffe097          	auipc	ra,0xffffe
    80003cb4:	5cc080e7          	jalr	1484(ra) # 8000227c <_ZN6ThreadC1Ev>
    80003cb8:	00008797          	auipc	a5,0x8
    80003cbc:	d5078793          	addi	a5,a5,-688 # 8000ba08 <_ZTV7WorkerC+0x10>
    80003cc0:	00f4b023          	sd	a5,0(s1)
    threads[2] = new WorkerC();
    80003cc4:	fc943823          	sd	s1,-48(s0)
    printString("ThreadC created\n");
    80003cc8:	00005517          	auipc	a0,0x5
    80003ccc:	61850513          	addi	a0,a0,1560 # 800092e0 <CONSOLE_STATUS+0x2d0>
    80003cd0:	00002097          	auipc	ra,0x2
    80003cd4:	9f0080e7          	jalr	-1552(ra) # 800056c0 <_Z11printStringPKc>

    threads[3] = new WorkerD();
    80003cd8:	02000513          	li	a0,32
    80003cdc:	ffffe097          	auipc	ra,0xffffe
    80003ce0:	468080e7          	jalr	1128(ra) # 80002144 <_Znwm>
    80003ce4:	00050493          	mv	s1,a0
    WorkerD():Thread() {}
    80003ce8:	ffffe097          	auipc	ra,0xffffe
    80003cec:	594080e7          	jalr	1428(ra) # 8000227c <_ZN6ThreadC1Ev>
    80003cf0:	00008797          	auipc	a5,0x8
    80003cf4:	d4078793          	addi	a5,a5,-704 # 8000ba30 <_ZTV7WorkerD+0x10>
    80003cf8:	00f4b023          	sd	a5,0(s1)
    threads[3] = new WorkerD();
    80003cfc:	fc943c23          	sd	s1,-40(s0)
    printString("ThreadD created\n");
    80003d00:	00005517          	auipc	a0,0x5
    80003d04:	5f850513          	addi	a0,a0,1528 # 800092f8 <CONSOLE_STATUS+0x2e8>
    80003d08:	00002097          	auipc	ra,0x2
    80003d0c:	9b8080e7          	jalr	-1608(ra) # 800056c0 <_Z11printStringPKc>

    for(int i=0; i<4; i++) {
    80003d10:	00000493          	li	s1,0
    80003d14:	00300793          	li	a5,3
    80003d18:	0297c663          	blt	a5,s1,80003d44 <_Z20Threads_CPP_API_testv+0x12c>
        threads[i]->start();
    80003d1c:	00349793          	slli	a5,s1,0x3
    80003d20:	fe040713          	addi	a4,s0,-32
    80003d24:	00f707b3          	add	a5,a4,a5
    80003d28:	fe07b503          	ld	a0,-32(a5)
    80003d2c:	ffffe097          	auipc	ra,0xffffe
    80003d30:	580080e7          	jalr	1408(ra) # 800022ac <_ZN6Thread5startEv>
    for(int i=0; i<4; i++) {
    80003d34:	0014849b          	addiw	s1,s1,1
    80003d38:	fddff06f          	j	80003d14 <_Z20Threads_CPP_API_testv+0xfc>
    }

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        Thread::dispatch();
    80003d3c:	ffffe097          	auipc	ra,0xffffe
    80003d40:	5b8080e7          	jalr	1464(ra) # 800022f4 <_ZN6Thread8dispatchEv>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    80003d44:	00008797          	auipc	a5,0x8
    80003d48:	16c7c783          	lbu	a5,364(a5) # 8000beb0 <_ZL9finishedA>
    80003d4c:	fe0788e3          	beqz	a5,80003d3c <_Z20Threads_CPP_API_testv+0x124>
    80003d50:	00008797          	auipc	a5,0x8
    80003d54:	1617c783          	lbu	a5,353(a5) # 8000beb1 <_ZL9finishedB>
    80003d58:	fe0782e3          	beqz	a5,80003d3c <_Z20Threads_CPP_API_testv+0x124>
    80003d5c:	00008797          	auipc	a5,0x8
    80003d60:	1567c783          	lbu	a5,342(a5) # 8000beb2 <_ZL9finishedC>
    80003d64:	fc078ce3          	beqz	a5,80003d3c <_Z20Threads_CPP_API_testv+0x124>
    80003d68:	00008797          	auipc	a5,0x8
    80003d6c:	14b7c783          	lbu	a5,331(a5) # 8000beb3 <_ZL9finishedD>
    80003d70:	fc0786e3          	beqz	a5,80003d3c <_Z20Threads_CPP_API_testv+0x124>
    80003d74:	fc040493          	addi	s1,s0,-64
    80003d78:	0080006f          	j	80003d80 <_Z20Threads_CPP_API_testv+0x168>
    }

    for (auto thread: threads) { delete thread; }
    80003d7c:	00848493          	addi	s1,s1,8
    80003d80:	fe040793          	addi	a5,s0,-32
    80003d84:	08f48663          	beq	s1,a5,80003e10 <_Z20Threads_CPP_API_testv+0x1f8>
    80003d88:	0004b503          	ld	a0,0(s1)
    80003d8c:	fe0508e3          	beqz	a0,80003d7c <_Z20Threads_CPP_API_testv+0x164>
    80003d90:	00053783          	ld	a5,0(a0)
    80003d94:	0087b783          	ld	a5,8(a5)
    80003d98:	000780e7          	jalr	a5
    80003d9c:	fe1ff06f          	j	80003d7c <_Z20Threads_CPP_API_testv+0x164>
    80003da0:	00050913          	mv	s2,a0
    threads[0] = new WorkerA();
    80003da4:	00048513          	mv	a0,s1
    80003da8:	ffffe097          	auipc	ra,0xffffe
    80003dac:	3c4080e7          	jalr	964(ra) # 8000216c <_ZdlPv>
    80003db0:	00090513          	mv	a0,s2
    80003db4:	00009097          	auipc	ra,0x9
    80003db8:	204080e7          	jalr	516(ra) # 8000cfb8 <_Unwind_Resume>
    80003dbc:	00050913          	mv	s2,a0
    threads[1] = new WorkerB();
    80003dc0:	00048513          	mv	a0,s1
    80003dc4:	ffffe097          	auipc	ra,0xffffe
    80003dc8:	3a8080e7          	jalr	936(ra) # 8000216c <_ZdlPv>
    80003dcc:	00090513          	mv	a0,s2
    80003dd0:	00009097          	auipc	ra,0x9
    80003dd4:	1e8080e7          	jalr	488(ra) # 8000cfb8 <_Unwind_Resume>
    80003dd8:	00050913          	mv	s2,a0
    threads[2] = new WorkerC();
    80003ddc:	00048513          	mv	a0,s1
    80003de0:	ffffe097          	auipc	ra,0xffffe
    80003de4:	38c080e7          	jalr	908(ra) # 8000216c <_ZdlPv>
    80003de8:	00090513          	mv	a0,s2
    80003dec:	00009097          	auipc	ra,0x9
    80003df0:	1cc080e7          	jalr	460(ra) # 8000cfb8 <_Unwind_Resume>
    80003df4:	00050913          	mv	s2,a0
    threads[3] = new WorkerD();
    80003df8:	00048513          	mv	a0,s1
    80003dfc:	ffffe097          	auipc	ra,0xffffe
    80003e00:	370080e7          	jalr	880(ra) # 8000216c <_ZdlPv>
    80003e04:	00090513          	mv	a0,s2
    80003e08:	00009097          	auipc	ra,0x9
    80003e0c:	1b0080e7          	jalr	432(ra) # 8000cfb8 <_Unwind_Resume>
}
    80003e10:	03813083          	ld	ra,56(sp)
    80003e14:	03013403          	ld	s0,48(sp)
    80003e18:	02813483          	ld	s1,40(sp)
    80003e1c:	02013903          	ld	s2,32(sp)
    80003e20:	04010113          	addi	sp,sp,64
    80003e24:	00008067          	ret

0000000080003e28 <_ZN7WorkerAD1Ev>:
class WorkerA: public Thread {
    80003e28:	ff010113          	addi	sp,sp,-16
    80003e2c:	00113423          	sd	ra,8(sp)
    80003e30:	00813023          	sd	s0,0(sp)
    80003e34:	01010413          	addi	s0,sp,16
    80003e38:	00008797          	auipc	a5,0x8
    80003e3c:	b8078793          	addi	a5,a5,-1152 # 8000b9b8 <_ZTV7WorkerA+0x10>
    80003e40:	00f53023          	sd	a5,0(a0)
    80003e44:	ffffe097          	auipc	ra,0xffffe
    80003e48:	268080e7          	jalr	616(ra) # 800020ac <_ZN6ThreadD1Ev>
    80003e4c:	00813083          	ld	ra,8(sp)
    80003e50:	00013403          	ld	s0,0(sp)
    80003e54:	01010113          	addi	sp,sp,16
    80003e58:	00008067          	ret

0000000080003e5c <_ZN7WorkerAD0Ev>:
    80003e5c:	fe010113          	addi	sp,sp,-32
    80003e60:	00113c23          	sd	ra,24(sp)
    80003e64:	00813823          	sd	s0,16(sp)
    80003e68:	00913423          	sd	s1,8(sp)
    80003e6c:	02010413          	addi	s0,sp,32
    80003e70:	00050493          	mv	s1,a0
    80003e74:	00008797          	auipc	a5,0x8
    80003e78:	b4478793          	addi	a5,a5,-1212 # 8000b9b8 <_ZTV7WorkerA+0x10>
    80003e7c:	00f53023          	sd	a5,0(a0)
    80003e80:	ffffe097          	auipc	ra,0xffffe
    80003e84:	22c080e7          	jalr	556(ra) # 800020ac <_ZN6ThreadD1Ev>
    80003e88:	00048513          	mv	a0,s1
    80003e8c:	ffffe097          	auipc	ra,0xffffe
    80003e90:	2e0080e7          	jalr	736(ra) # 8000216c <_ZdlPv>
    80003e94:	01813083          	ld	ra,24(sp)
    80003e98:	01013403          	ld	s0,16(sp)
    80003e9c:	00813483          	ld	s1,8(sp)
    80003ea0:	02010113          	addi	sp,sp,32
    80003ea4:	00008067          	ret

0000000080003ea8 <_ZN7WorkerBD1Ev>:
class WorkerB: public Thread {
    80003ea8:	ff010113          	addi	sp,sp,-16
    80003eac:	00113423          	sd	ra,8(sp)
    80003eb0:	00813023          	sd	s0,0(sp)
    80003eb4:	01010413          	addi	s0,sp,16
    80003eb8:	00008797          	auipc	a5,0x8
    80003ebc:	b2878793          	addi	a5,a5,-1240 # 8000b9e0 <_ZTV7WorkerB+0x10>
    80003ec0:	00f53023          	sd	a5,0(a0)
    80003ec4:	ffffe097          	auipc	ra,0xffffe
    80003ec8:	1e8080e7          	jalr	488(ra) # 800020ac <_ZN6ThreadD1Ev>
    80003ecc:	00813083          	ld	ra,8(sp)
    80003ed0:	00013403          	ld	s0,0(sp)
    80003ed4:	01010113          	addi	sp,sp,16
    80003ed8:	00008067          	ret

0000000080003edc <_ZN7WorkerBD0Ev>:
    80003edc:	fe010113          	addi	sp,sp,-32
    80003ee0:	00113c23          	sd	ra,24(sp)
    80003ee4:	00813823          	sd	s0,16(sp)
    80003ee8:	00913423          	sd	s1,8(sp)
    80003eec:	02010413          	addi	s0,sp,32
    80003ef0:	00050493          	mv	s1,a0
    80003ef4:	00008797          	auipc	a5,0x8
    80003ef8:	aec78793          	addi	a5,a5,-1300 # 8000b9e0 <_ZTV7WorkerB+0x10>
    80003efc:	00f53023          	sd	a5,0(a0)
    80003f00:	ffffe097          	auipc	ra,0xffffe
    80003f04:	1ac080e7          	jalr	428(ra) # 800020ac <_ZN6ThreadD1Ev>
    80003f08:	00048513          	mv	a0,s1
    80003f0c:	ffffe097          	auipc	ra,0xffffe
    80003f10:	260080e7          	jalr	608(ra) # 8000216c <_ZdlPv>
    80003f14:	01813083          	ld	ra,24(sp)
    80003f18:	01013403          	ld	s0,16(sp)
    80003f1c:	00813483          	ld	s1,8(sp)
    80003f20:	02010113          	addi	sp,sp,32
    80003f24:	00008067          	ret

0000000080003f28 <_ZN7WorkerCD1Ev>:
class WorkerC: public Thread {
    80003f28:	ff010113          	addi	sp,sp,-16
    80003f2c:	00113423          	sd	ra,8(sp)
    80003f30:	00813023          	sd	s0,0(sp)
    80003f34:	01010413          	addi	s0,sp,16
    80003f38:	00008797          	auipc	a5,0x8
    80003f3c:	ad078793          	addi	a5,a5,-1328 # 8000ba08 <_ZTV7WorkerC+0x10>
    80003f40:	00f53023          	sd	a5,0(a0)
    80003f44:	ffffe097          	auipc	ra,0xffffe
    80003f48:	168080e7          	jalr	360(ra) # 800020ac <_ZN6ThreadD1Ev>
    80003f4c:	00813083          	ld	ra,8(sp)
    80003f50:	00013403          	ld	s0,0(sp)
    80003f54:	01010113          	addi	sp,sp,16
    80003f58:	00008067          	ret

0000000080003f5c <_ZN7WorkerCD0Ev>:
    80003f5c:	fe010113          	addi	sp,sp,-32
    80003f60:	00113c23          	sd	ra,24(sp)
    80003f64:	00813823          	sd	s0,16(sp)
    80003f68:	00913423          	sd	s1,8(sp)
    80003f6c:	02010413          	addi	s0,sp,32
    80003f70:	00050493          	mv	s1,a0
    80003f74:	00008797          	auipc	a5,0x8
    80003f78:	a9478793          	addi	a5,a5,-1388 # 8000ba08 <_ZTV7WorkerC+0x10>
    80003f7c:	00f53023          	sd	a5,0(a0)
    80003f80:	ffffe097          	auipc	ra,0xffffe
    80003f84:	12c080e7          	jalr	300(ra) # 800020ac <_ZN6ThreadD1Ev>
    80003f88:	00048513          	mv	a0,s1
    80003f8c:	ffffe097          	auipc	ra,0xffffe
    80003f90:	1e0080e7          	jalr	480(ra) # 8000216c <_ZdlPv>
    80003f94:	01813083          	ld	ra,24(sp)
    80003f98:	01013403          	ld	s0,16(sp)
    80003f9c:	00813483          	ld	s1,8(sp)
    80003fa0:	02010113          	addi	sp,sp,32
    80003fa4:	00008067          	ret

0000000080003fa8 <_ZN7WorkerDD1Ev>:
class WorkerD: public Thread {
    80003fa8:	ff010113          	addi	sp,sp,-16
    80003fac:	00113423          	sd	ra,8(sp)
    80003fb0:	00813023          	sd	s0,0(sp)
    80003fb4:	01010413          	addi	s0,sp,16
    80003fb8:	00008797          	auipc	a5,0x8
    80003fbc:	a7878793          	addi	a5,a5,-1416 # 8000ba30 <_ZTV7WorkerD+0x10>
    80003fc0:	00f53023          	sd	a5,0(a0)
    80003fc4:	ffffe097          	auipc	ra,0xffffe
    80003fc8:	0e8080e7          	jalr	232(ra) # 800020ac <_ZN6ThreadD1Ev>
    80003fcc:	00813083          	ld	ra,8(sp)
    80003fd0:	00013403          	ld	s0,0(sp)
    80003fd4:	01010113          	addi	sp,sp,16
    80003fd8:	00008067          	ret

0000000080003fdc <_ZN7WorkerDD0Ev>:
    80003fdc:	fe010113          	addi	sp,sp,-32
    80003fe0:	00113c23          	sd	ra,24(sp)
    80003fe4:	00813823          	sd	s0,16(sp)
    80003fe8:	00913423          	sd	s1,8(sp)
    80003fec:	02010413          	addi	s0,sp,32
    80003ff0:	00050493          	mv	s1,a0
    80003ff4:	00008797          	auipc	a5,0x8
    80003ff8:	a3c78793          	addi	a5,a5,-1476 # 8000ba30 <_ZTV7WorkerD+0x10>
    80003ffc:	00f53023          	sd	a5,0(a0)
    80004000:	ffffe097          	auipc	ra,0xffffe
    80004004:	0ac080e7          	jalr	172(ra) # 800020ac <_ZN6ThreadD1Ev>
    80004008:	00048513          	mv	a0,s1
    8000400c:	ffffe097          	auipc	ra,0xffffe
    80004010:	160080e7          	jalr	352(ra) # 8000216c <_ZdlPv>
    80004014:	01813083          	ld	ra,24(sp)
    80004018:	01013403          	ld	s0,16(sp)
    8000401c:	00813483          	ld	s1,8(sp)
    80004020:	02010113          	addi	sp,sp,32
    80004024:	00008067          	ret

0000000080004028 <_ZN7WorkerA3runEv>:
    void run() override {
    80004028:	ff010113          	addi	sp,sp,-16
    8000402c:	00113423          	sd	ra,8(sp)
    80004030:	00813023          	sd	s0,0(sp)
    80004034:	01010413          	addi	s0,sp,16
        workerBodyA(nullptr);
    80004038:	00000593          	li	a1,0
    8000403c:	fffff097          	auipc	ra,0xfffff
    80004040:	774080e7          	jalr	1908(ra) # 800037b0 <_ZN7WorkerA11workerBodyAEPv>
    }
    80004044:	00813083          	ld	ra,8(sp)
    80004048:	00013403          	ld	s0,0(sp)
    8000404c:	01010113          	addi	sp,sp,16
    80004050:	00008067          	ret

0000000080004054 <_ZN7WorkerB3runEv>:
    void run() override {
    80004054:	ff010113          	addi	sp,sp,-16
    80004058:	00113423          	sd	ra,8(sp)
    8000405c:	00813023          	sd	s0,0(sp)
    80004060:	01010413          	addi	s0,sp,16
        workerBodyB(nullptr);
    80004064:	00000593          	li	a1,0
    80004068:	00000097          	auipc	ra,0x0
    8000406c:	814080e7          	jalr	-2028(ra) # 8000387c <_ZN7WorkerB11workerBodyBEPv>
    }
    80004070:	00813083          	ld	ra,8(sp)
    80004074:	00013403          	ld	s0,0(sp)
    80004078:	01010113          	addi	sp,sp,16
    8000407c:	00008067          	ret

0000000080004080 <_ZN7WorkerC3runEv>:
    void run() override {
    80004080:	ff010113          	addi	sp,sp,-16
    80004084:	00113423          	sd	ra,8(sp)
    80004088:	00813023          	sd	s0,0(sp)
    8000408c:	01010413          	addi	s0,sp,16
        workerBodyC(nullptr);
    80004090:	00000593          	li	a1,0
    80004094:	00000097          	auipc	ra,0x0
    80004098:	8bc080e7          	jalr	-1860(ra) # 80003950 <_ZN7WorkerC11workerBodyCEPv>
    }
    8000409c:	00813083          	ld	ra,8(sp)
    800040a0:	00013403          	ld	s0,0(sp)
    800040a4:	01010113          	addi	sp,sp,16
    800040a8:	00008067          	ret

00000000800040ac <_ZN7WorkerD3runEv>:
    void run() override {
    800040ac:	ff010113          	addi	sp,sp,-16
    800040b0:	00113423          	sd	ra,8(sp)
    800040b4:	00813023          	sd	s0,0(sp)
    800040b8:	01010413          	addi	s0,sp,16
        workerBodyD(nullptr);
    800040bc:	00000593          	li	a1,0
    800040c0:	00000097          	auipc	ra,0x0
    800040c4:	a10080e7          	jalr	-1520(ra) # 80003ad0 <_ZN7WorkerD11workerBodyDEPv>
    }
    800040c8:	00813083          	ld	ra,8(sp)
    800040cc:	00013403          	ld	s0,0(sp)
    800040d0:	01010113          	addi	sp,sp,16
    800040d4:	00008067          	ret

00000000800040d8 <_Z20testConsumerProducerv>:

        td->sem->signal();
    }
};

void testConsumerProducer() {
    800040d8:	f8010113          	addi	sp,sp,-128
    800040dc:	06113c23          	sd	ra,120(sp)
    800040e0:	06813823          	sd	s0,112(sp)
    800040e4:	06913423          	sd	s1,104(sp)
    800040e8:	07213023          	sd	s2,96(sp)
    800040ec:	05313c23          	sd	s3,88(sp)
    800040f0:	05413823          	sd	s4,80(sp)
    800040f4:	05513423          	sd	s5,72(sp)
    800040f8:	05613023          	sd	s6,64(sp)
    800040fc:	03713c23          	sd	s7,56(sp)
    80004100:	03813823          	sd	s8,48(sp)
    80004104:	03913423          	sd	s9,40(sp)
    80004108:	08010413          	addi	s0,sp,128
    delete waitForAll;
    for (int i = 0; i < threadNum; i++) {
        delete producers[i];
    }
    delete consumer;
    delete buffer;
    8000410c:	00010c13          	mv	s8,sp
    printString("Unesite broj proizvodjaca?\n");
    80004110:	00005517          	auipc	a0,0x5
    80004114:	02050513          	addi	a0,a0,32 # 80009130 <CONSOLE_STATUS+0x120>
    80004118:	00001097          	auipc	ra,0x1
    8000411c:	5a8080e7          	jalr	1448(ra) # 800056c0 <_Z11printStringPKc>
    getString(input, 30);
    80004120:	01e00593          	li	a1,30
    80004124:	f8040493          	addi	s1,s0,-128
    80004128:	00048513          	mv	a0,s1
    8000412c:	00001097          	auipc	ra,0x1
    80004130:	61c080e7          	jalr	1564(ra) # 80005748 <_Z9getStringPci>
    threadNum = stringToInt(input);
    80004134:	00048513          	mv	a0,s1
    80004138:	00001097          	auipc	ra,0x1
    8000413c:	6e8080e7          	jalr	1768(ra) # 80005820 <_Z11stringToIntPKc>
    80004140:	00050993          	mv	s3,a0
    printString("Unesite velicinu bafera?\n");
    80004144:	00005517          	auipc	a0,0x5
    80004148:	00c50513          	addi	a0,a0,12 # 80009150 <CONSOLE_STATUS+0x140>
    8000414c:	00001097          	auipc	ra,0x1
    80004150:	574080e7          	jalr	1396(ra) # 800056c0 <_Z11printStringPKc>
    getString(input, 30);
    80004154:	01e00593          	li	a1,30
    80004158:	00048513          	mv	a0,s1
    8000415c:	00001097          	auipc	ra,0x1
    80004160:	5ec080e7          	jalr	1516(ra) # 80005748 <_Z9getStringPci>
    n = stringToInt(input);
    80004164:	00048513          	mv	a0,s1
    80004168:	00001097          	auipc	ra,0x1
    8000416c:	6b8080e7          	jalr	1720(ra) # 80005820 <_Z11stringToIntPKc>
    80004170:	00050493          	mv	s1,a0
    printString("Broj proizvodjaca ");
    80004174:	00005517          	auipc	a0,0x5
    80004178:	ffc50513          	addi	a0,a0,-4 # 80009170 <CONSOLE_STATUS+0x160>
    8000417c:	00001097          	auipc	ra,0x1
    80004180:	544080e7          	jalr	1348(ra) # 800056c0 <_Z11printStringPKc>
    printInt(threadNum);
    80004184:	00000613          	li	a2,0
    80004188:	00a00593          	li	a1,10
    8000418c:	00098513          	mv	a0,s3
    80004190:	00001097          	auipc	ra,0x1
    80004194:	6e0080e7          	jalr	1760(ra) # 80005870 <_Z8printIntiii>
    printString(" i velicina bafera ");
    80004198:	00005517          	auipc	a0,0x5
    8000419c:	ff050513          	addi	a0,a0,-16 # 80009188 <CONSOLE_STATUS+0x178>
    800041a0:	00001097          	auipc	ra,0x1
    800041a4:	520080e7          	jalr	1312(ra) # 800056c0 <_Z11printStringPKc>
    printInt(n);
    800041a8:	00000613          	li	a2,0
    800041ac:	00a00593          	li	a1,10
    800041b0:	00048513          	mv	a0,s1
    800041b4:	00001097          	auipc	ra,0x1
    800041b8:	6bc080e7          	jalr	1724(ra) # 80005870 <_Z8printIntiii>
    printString(".\n");
    800041bc:	00005517          	auipc	a0,0x5
    800041c0:	fe450513          	addi	a0,a0,-28 # 800091a0 <CONSOLE_STATUS+0x190>
    800041c4:	00001097          	auipc	ra,0x1
    800041c8:	4fc080e7          	jalr	1276(ra) # 800056c0 <_Z11printStringPKc>
    if (threadNum > n) {
    800041cc:	0334c463          	blt	s1,s3,800041f4 <_Z20testConsumerProducerv+0x11c>
    } else if (threadNum < 1) {
    800041d0:	03305c63          	blez	s3,80004208 <_Z20testConsumerProducerv+0x130>
    BufferCPP *buffer = new BufferCPP(n);
    800041d4:	03800513          	li	a0,56
    800041d8:	ffffe097          	auipc	ra,0xffffe
    800041dc:	f6c080e7          	jalr	-148(ra) # 80002144 <_Znwm>
    800041e0:	00050a93          	mv	s5,a0
    800041e4:	00048593          	mv	a1,s1
    800041e8:	00001097          	auipc	ra,0x1
    800041ec:	7a8080e7          	jalr	1960(ra) # 80005990 <_ZN9BufferCPPC1Ei>
    800041f0:	0300006f          	j	80004220 <_Z20testConsumerProducerv+0x148>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    800041f4:	00005517          	auipc	a0,0x5
    800041f8:	fb450513          	addi	a0,a0,-76 # 800091a8 <CONSOLE_STATUS+0x198>
    800041fc:	00001097          	auipc	ra,0x1
    80004200:	4c4080e7          	jalr	1220(ra) # 800056c0 <_Z11printStringPKc>
        return;
    80004204:	0140006f          	j	80004218 <_Z20testConsumerProducerv+0x140>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    80004208:	00005517          	auipc	a0,0x5
    8000420c:	fe050513          	addi	a0,a0,-32 # 800091e8 <CONSOLE_STATUS+0x1d8>
    80004210:	00001097          	auipc	ra,0x1
    80004214:	4b0080e7          	jalr	1200(ra) # 800056c0 <_Z11printStringPKc>
        return;
    80004218:	000c0113          	mv	sp,s8
    8000421c:	2140006f          	j	80004430 <_Z20testConsumerProducerv+0x358>
    waitForAll = new Semaphore(0);
    80004220:	01000513          	li	a0,16
    80004224:	ffffe097          	auipc	ra,0xffffe
    80004228:	f20080e7          	jalr	-224(ra) # 80002144 <_Znwm>
    8000422c:	00050913          	mv	s2,a0
    80004230:	00000593          	li	a1,0
    80004234:	ffffe097          	auipc	ra,0xffffe
    80004238:	168080e7          	jalr	360(ra) # 8000239c <_ZN9SemaphoreC1Ej>
    8000423c:	00008797          	auipc	a5,0x8
    80004240:	c927b223          	sd	s2,-892(a5) # 8000bec0 <_ZL10waitForAll>
    Thread *producers[threadNum];
    80004244:	00399793          	slli	a5,s3,0x3
    80004248:	00f78793          	addi	a5,a5,15
    8000424c:	ff07f793          	andi	a5,a5,-16
    80004250:	40f10133          	sub	sp,sp,a5
    80004254:	00010a13          	mv	s4,sp
    thread_data threadData[threadNum + 1];
    80004258:	0019871b          	addiw	a4,s3,1
    8000425c:	00171793          	slli	a5,a4,0x1
    80004260:	00e787b3          	add	a5,a5,a4
    80004264:	00379793          	slli	a5,a5,0x3
    80004268:	00f78793          	addi	a5,a5,15
    8000426c:	ff07f793          	andi	a5,a5,-16
    80004270:	40f10133          	sub	sp,sp,a5
    80004274:	00010b13          	mv	s6,sp
    threadData[threadNum].id = threadNum;
    80004278:	00199493          	slli	s1,s3,0x1
    8000427c:	013484b3          	add	s1,s1,s3
    80004280:	00349493          	slli	s1,s1,0x3
    80004284:	009b04b3          	add	s1,s6,s1
    80004288:	0134a023          	sw	s3,0(s1)
    threadData[threadNum].buffer = buffer;
    8000428c:	0154b423          	sd	s5,8(s1)
    threadData[threadNum].sem = waitForAll;
    80004290:	0124b823          	sd	s2,16(s1)
    Thread *consumer = new Consumer(&threadData[threadNum]);
    80004294:	02800513          	li	a0,40
    80004298:	ffffe097          	auipc	ra,0xffffe
    8000429c:	eac080e7          	jalr	-340(ra) # 80002144 <_Znwm>
    800042a0:	00050b93          	mv	s7,a0
    Consumer(thread_data *_td) : Thread(), td(_td) {}
    800042a4:	ffffe097          	auipc	ra,0xffffe
    800042a8:	fd8080e7          	jalr	-40(ra) # 8000227c <_ZN6ThreadC1Ev>
    800042ac:	00007797          	auipc	a5,0x7
    800042b0:	7fc78793          	addi	a5,a5,2044 # 8000baa8 <_ZTV8Consumer+0x10>
    800042b4:	00fbb023          	sd	a5,0(s7)
    800042b8:	029bb023          	sd	s1,32(s7)
    consumer->start();
    800042bc:	000b8513          	mv	a0,s7
    800042c0:	ffffe097          	auipc	ra,0xffffe
    800042c4:	fec080e7          	jalr	-20(ra) # 800022ac <_ZN6Thread5startEv>
    threadData[0].id = 0;
    800042c8:	000b2023          	sw	zero,0(s6)
    threadData[0].buffer = buffer;
    800042cc:	015b3423          	sd	s5,8(s6)
    threadData[0].sem = waitForAll;
    800042d0:	00008797          	auipc	a5,0x8
    800042d4:	bf07b783          	ld	a5,-1040(a5) # 8000bec0 <_ZL10waitForAll>
    800042d8:	00fb3823          	sd	a5,16(s6)
    producers[0] = new ProducerKeyborad(&threadData[0]);
    800042dc:	02800513          	li	a0,40
    800042e0:	ffffe097          	auipc	ra,0xffffe
    800042e4:	e64080e7          	jalr	-412(ra) # 80002144 <_Znwm>
    800042e8:	00050493          	mv	s1,a0
    ProducerKeyborad(thread_data *_td) : Thread(), td(_td) {}
    800042ec:	ffffe097          	auipc	ra,0xffffe
    800042f0:	f90080e7          	jalr	-112(ra) # 8000227c <_ZN6ThreadC1Ev>
    800042f4:	00007797          	auipc	a5,0x7
    800042f8:	76478793          	addi	a5,a5,1892 # 8000ba58 <_ZTV16ProducerKeyborad+0x10>
    800042fc:	00f4b023          	sd	a5,0(s1)
    80004300:	0364b023          	sd	s6,32(s1)
    producers[0] = new ProducerKeyborad(&threadData[0]);
    80004304:	009a3023          	sd	s1,0(s4)
    producers[0]->start();
    80004308:	00048513          	mv	a0,s1
    8000430c:	ffffe097          	auipc	ra,0xffffe
    80004310:	fa0080e7          	jalr	-96(ra) # 800022ac <_ZN6Thread5startEv>
    for (int i = 1; i < threadNum; i++) {
    80004314:	00100913          	li	s2,1
    80004318:	0300006f          	j	80004348 <_Z20testConsumerProducerv+0x270>
    Producer(thread_data *_td) : Thread(), td(_td) {}
    8000431c:	00007797          	auipc	a5,0x7
    80004320:	76478793          	addi	a5,a5,1892 # 8000ba80 <_ZTV8Producer+0x10>
    80004324:	00fcb023          	sd	a5,0(s9)
    80004328:	029cb023          	sd	s1,32(s9)
        producers[i] = new Producer(&threadData[i]);
    8000432c:	00391793          	slli	a5,s2,0x3
    80004330:	00fa07b3          	add	a5,s4,a5
    80004334:	0197b023          	sd	s9,0(a5)
        producers[i]->start();
    80004338:	000c8513          	mv	a0,s9
    8000433c:	ffffe097          	auipc	ra,0xffffe
    80004340:	f70080e7          	jalr	-144(ra) # 800022ac <_ZN6Thread5startEv>
    for (int i = 1; i < threadNum; i++) {
    80004344:	0019091b          	addiw	s2,s2,1
    80004348:	05395263          	bge	s2,s3,8000438c <_Z20testConsumerProducerv+0x2b4>
        threadData[i].id = i;
    8000434c:	00191493          	slli	s1,s2,0x1
    80004350:	012484b3          	add	s1,s1,s2
    80004354:	00349493          	slli	s1,s1,0x3
    80004358:	009b04b3          	add	s1,s6,s1
    8000435c:	0124a023          	sw	s2,0(s1)
        threadData[i].buffer = buffer;
    80004360:	0154b423          	sd	s5,8(s1)
        threadData[i].sem = waitForAll;
    80004364:	00008797          	auipc	a5,0x8
    80004368:	b5c7b783          	ld	a5,-1188(a5) # 8000bec0 <_ZL10waitForAll>
    8000436c:	00f4b823          	sd	a5,16(s1)
        producers[i] = new Producer(&threadData[i]);
    80004370:	02800513          	li	a0,40
    80004374:	ffffe097          	auipc	ra,0xffffe
    80004378:	dd0080e7          	jalr	-560(ra) # 80002144 <_Znwm>
    8000437c:	00050c93          	mv	s9,a0
    Producer(thread_data *_td) : Thread(), td(_td) {}
    80004380:	ffffe097          	auipc	ra,0xffffe
    80004384:	efc080e7          	jalr	-260(ra) # 8000227c <_ZN6ThreadC1Ev>
    80004388:	f95ff06f          	j	8000431c <_Z20testConsumerProducerv+0x244>
    Thread::dispatch();
    8000438c:	ffffe097          	auipc	ra,0xffffe
    80004390:	f68080e7          	jalr	-152(ra) # 800022f4 <_ZN6Thread8dispatchEv>
    for (int i = 0; i <= threadNum; i++) {
    80004394:	00000493          	li	s1,0
    80004398:	0099ce63          	blt	s3,s1,800043b4 <_Z20testConsumerProducerv+0x2dc>
        waitForAll->wait();
    8000439c:	00008517          	auipc	a0,0x8
    800043a0:	b2453503          	ld	a0,-1244(a0) # 8000bec0 <_ZL10waitForAll>
    800043a4:	ffffe097          	auipc	ra,0xffffe
    800043a8:	034080e7          	jalr	52(ra) # 800023d8 <_ZN9Semaphore4waitEv>
    for (int i = 0; i <= threadNum; i++) {
    800043ac:	0014849b          	addiw	s1,s1,1
    800043b0:	fe9ff06f          	j	80004398 <_Z20testConsumerProducerv+0x2c0>
    delete waitForAll;
    800043b4:	00008517          	auipc	a0,0x8
    800043b8:	b0c53503          	ld	a0,-1268(a0) # 8000bec0 <_ZL10waitForAll>
    800043bc:	00050863          	beqz	a0,800043cc <_Z20testConsumerProducerv+0x2f4>
    800043c0:	00053783          	ld	a5,0(a0)
    800043c4:	0087b783          	ld	a5,8(a5)
    800043c8:	000780e7          	jalr	a5
    for (int i = 0; i <= threadNum; i++) {
    800043cc:	00000493          	li	s1,0
    800043d0:	0080006f          	j	800043d8 <_Z20testConsumerProducerv+0x300>
    for (int i = 0; i < threadNum; i++) {
    800043d4:	0014849b          	addiw	s1,s1,1
    800043d8:	0334d263          	bge	s1,s3,800043fc <_Z20testConsumerProducerv+0x324>
        delete producers[i];
    800043dc:	00349793          	slli	a5,s1,0x3
    800043e0:	00fa07b3          	add	a5,s4,a5
    800043e4:	0007b503          	ld	a0,0(a5)
    800043e8:	fe0506e3          	beqz	a0,800043d4 <_Z20testConsumerProducerv+0x2fc>
    800043ec:	00053783          	ld	a5,0(a0)
    800043f0:	0087b783          	ld	a5,8(a5)
    800043f4:	000780e7          	jalr	a5
    800043f8:	fddff06f          	j	800043d4 <_Z20testConsumerProducerv+0x2fc>
    delete consumer;
    800043fc:	000b8a63          	beqz	s7,80004410 <_Z20testConsumerProducerv+0x338>
    80004400:	000bb783          	ld	a5,0(s7)
    80004404:	0087b783          	ld	a5,8(a5)
    80004408:	000b8513          	mv	a0,s7
    8000440c:	000780e7          	jalr	a5
    delete buffer;
    80004410:	000a8e63          	beqz	s5,8000442c <_Z20testConsumerProducerv+0x354>
    80004414:	000a8513          	mv	a0,s5
    80004418:	00002097          	auipc	ra,0x2
    8000441c:	870080e7          	jalr	-1936(ra) # 80005c88 <_ZN9BufferCPPD1Ev>
    80004420:	000a8513          	mv	a0,s5
    80004424:	ffffe097          	auipc	ra,0xffffe
    80004428:	d48080e7          	jalr	-696(ra) # 8000216c <_ZdlPv>
    8000442c:	000c0113          	mv	sp,s8
}
    80004430:	f8040113          	addi	sp,s0,-128
    80004434:	07813083          	ld	ra,120(sp)
    80004438:	07013403          	ld	s0,112(sp)
    8000443c:	06813483          	ld	s1,104(sp)
    80004440:	06013903          	ld	s2,96(sp)
    80004444:	05813983          	ld	s3,88(sp)
    80004448:	05013a03          	ld	s4,80(sp)
    8000444c:	04813a83          	ld	s5,72(sp)
    80004450:	04013b03          	ld	s6,64(sp)
    80004454:	03813b83          	ld	s7,56(sp)
    80004458:	03013c03          	ld	s8,48(sp)
    8000445c:	02813c83          	ld	s9,40(sp)
    80004460:	08010113          	addi	sp,sp,128
    80004464:	00008067          	ret
    80004468:	00050493          	mv	s1,a0
    BufferCPP *buffer = new BufferCPP(n);
    8000446c:	000a8513          	mv	a0,s5
    80004470:	ffffe097          	auipc	ra,0xffffe
    80004474:	cfc080e7          	jalr	-772(ra) # 8000216c <_ZdlPv>
    80004478:	00048513          	mv	a0,s1
    8000447c:	00009097          	auipc	ra,0x9
    80004480:	b3c080e7          	jalr	-1220(ra) # 8000cfb8 <_Unwind_Resume>
    80004484:	00050493          	mv	s1,a0
    waitForAll = new Semaphore(0);
    80004488:	00090513          	mv	a0,s2
    8000448c:	ffffe097          	auipc	ra,0xffffe
    80004490:	ce0080e7          	jalr	-800(ra) # 8000216c <_ZdlPv>
    80004494:	00048513          	mv	a0,s1
    80004498:	00009097          	auipc	ra,0x9
    8000449c:	b20080e7          	jalr	-1248(ra) # 8000cfb8 <_Unwind_Resume>
    800044a0:	00050493          	mv	s1,a0
    Thread *consumer = new Consumer(&threadData[threadNum]);
    800044a4:	000b8513          	mv	a0,s7
    800044a8:	ffffe097          	auipc	ra,0xffffe
    800044ac:	cc4080e7          	jalr	-828(ra) # 8000216c <_ZdlPv>
    800044b0:	00048513          	mv	a0,s1
    800044b4:	00009097          	auipc	ra,0x9
    800044b8:	b04080e7          	jalr	-1276(ra) # 8000cfb8 <_Unwind_Resume>
    800044bc:	00050913          	mv	s2,a0
    producers[0] = new ProducerKeyborad(&threadData[0]);
    800044c0:	00048513          	mv	a0,s1
    800044c4:	ffffe097          	auipc	ra,0xffffe
    800044c8:	ca8080e7          	jalr	-856(ra) # 8000216c <_ZdlPv>
    800044cc:	00090513          	mv	a0,s2
    800044d0:	00009097          	auipc	ra,0x9
    800044d4:	ae8080e7          	jalr	-1304(ra) # 8000cfb8 <_Unwind_Resume>
    800044d8:	00050493          	mv	s1,a0
        producers[i] = new Producer(&threadData[i]);
    800044dc:	000c8513          	mv	a0,s9
    800044e0:	ffffe097          	auipc	ra,0xffffe
    800044e4:	c8c080e7          	jalr	-884(ra) # 8000216c <_ZdlPv>
    800044e8:	00048513          	mv	a0,s1
    800044ec:	00009097          	auipc	ra,0x9
    800044f0:	acc080e7          	jalr	-1332(ra) # 8000cfb8 <_Unwind_Resume>

00000000800044f4 <_ZN8Consumer3runEv>:
    void run() override {
    800044f4:	fd010113          	addi	sp,sp,-48
    800044f8:	02113423          	sd	ra,40(sp)
    800044fc:	02813023          	sd	s0,32(sp)
    80004500:	00913c23          	sd	s1,24(sp)
    80004504:	01213823          	sd	s2,16(sp)
    80004508:	01313423          	sd	s3,8(sp)
    8000450c:	03010413          	addi	s0,sp,48
    80004510:	00050913          	mv	s2,a0
        int i = 0;
    80004514:	00000993          	li	s3,0
    80004518:	0100006f          	j	80004528 <_ZN8Consumer3runEv+0x34>
                Console::putc('\n');
    8000451c:	00a00513          	li	a0,10
    80004520:	ffffe097          	auipc	ra,0xffffe
    80004524:	d04080e7          	jalr	-764(ra) # 80002224 <_ZN7Console4putcEc>
        while (!threadEnd) {
    80004528:	00008797          	auipc	a5,0x8
    8000452c:	9907a783          	lw	a5,-1648(a5) # 8000beb8 <_ZL9threadEnd>
    80004530:	04079a63          	bnez	a5,80004584 <_ZN8Consumer3runEv+0x90>
            int key = td->buffer->get();
    80004534:	02093783          	ld	a5,32(s2)
    80004538:	0087b503          	ld	a0,8(a5)
    8000453c:	00001097          	auipc	ra,0x1
    80004540:	638080e7          	jalr	1592(ra) # 80005b74 <_ZN9BufferCPP3getEv>
            i++;
    80004544:	0019849b          	addiw	s1,s3,1
    80004548:	0004899b          	sext.w	s3,s1
            Console::putc(key);
    8000454c:	0ff57513          	andi	a0,a0,255
    80004550:	ffffe097          	auipc	ra,0xffffe
    80004554:	cd4080e7          	jalr	-812(ra) # 80002224 <_ZN7Console4putcEc>
            if (i % 80 == 0) {
    80004558:	05000793          	li	a5,80
    8000455c:	02f4e4bb          	remw	s1,s1,a5
    80004560:	fc0494e3          	bnez	s1,80004528 <_ZN8Consumer3runEv+0x34>
    80004564:	fb9ff06f          	j	8000451c <_ZN8Consumer3runEv+0x28>
            int key = td->buffer->get();
    80004568:	02093783          	ld	a5,32(s2)
    8000456c:	0087b503          	ld	a0,8(a5)
    80004570:	00001097          	auipc	ra,0x1
    80004574:	604080e7          	jalr	1540(ra) # 80005b74 <_ZN9BufferCPP3getEv>
            Console::putc(key);
    80004578:	0ff57513          	andi	a0,a0,255
    8000457c:	ffffe097          	auipc	ra,0xffffe
    80004580:	ca8080e7          	jalr	-856(ra) # 80002224 <_ZN7Console4putcEc>
        while (td->buffer->getCnt() > 0) {
    80004584:	02093783          	ld	a5,32(s2)
    80004588:	0087b503          	ld	a0,8(a5)
    8000458c:	00001097          	auipc	ra,0x1
    80004590:	674080e7          	jalr	1652(ra) # 80005c00 <_ZN9BufferCPP6getCntEv>
    80004594:	fca04ae3          	bgtz	a0,80004568 <_ZN8Consumer3runEv+0x74>
        td->sem->signal();
    80004598:	02093783          	ld	a5,32(s2)
    8000459c:	0107b503          	ld	a0,16(a5)
    800045a0:	ffffe097          	auipc	ra,0xffffe
    800045a4:	e64080e7          	jalr	-412(ra) # 80002404 <_ZN9Semaphore6signalEv>
    }
    800045a8:	02813083          	ld	ra,40(sp)
    800045ac:	02013403          	ld	s0,32(sp)
    800045b0:	01813483          	ld	s1,24(sp)
    800045b4:	01013903          	ld	s2,16(sp)
    800045b8:	00813983          	ld	s3,8(sp)
    800045bc:	03010113          	addi	sp,sp,48
    800045c0:	00008067          	ret

00000000800045c4 <_ZN8ConsumerD1Ev>:
class Consumer : public Thread {
    800045c4:	ff010113          	addi	sp,sp,-16
    800045c8:	00113423          	sd	ra,8(sp)
    800045cc:	00813023          	sd	s0,0(sp)
    800045d0:	01010413          	addi	s0,sp,16
    800045d4:	00007797          	auipc	a5,0x7
    800045d8:	4d478793          	addi	a5,a5,1236 # 8000baa8 <_ZTV8Consumer+0x10>
    800045dc:	00f53023          	sd	a5,0(a0)
    800045e0:	ffffe097          	auipc	ra,0xffffe
    800045e4:	acc080e7          	jalr	-1332(ra) # 800020ac <_ZN6ThreadD1Ev>
    800045e8:	00813083          	ld	ra,8(sp)
    800045ec:	00013403          	ld	s0,0(sp)
    800045f0:	01010113          	addi	sp,sp,16
    800045f4:	00008067          	ret

00000000800045f8 <_ZN8ConsumerD0Ev>:
    800045f8:	fe010113          	addi	sp,sp,-32
    800045fc:	00113c23          	sd	ra,24(sp)
    80004600:	00813823          	sd	s0,16(sp)
    80004604:	00913423          	sd	s1,8(sp)
    80004608:	02010413          	addi	s0,sp,32
    8000460c:	00050493          	mv	s1,a0
    80004610:	00007797          	auipc	a5,0x7
    80004614:	49878793          	addi	a5,a5,1176 # 8000baa8 <_ZTV8Consumer+0x10>
    80004618:	00f53023          	sd	a5,0(a0)
    8000461c:	ffffe097          	auipc	ra,0xffffe
    80004620:	a90080e7          	jalr	-1392(ra) # 800020ac <_ZN6ThreadD1Ev>
    80004624:	00048513          	mv	a0,s1
    80004628:	ffffe097          	auipc	ra,0xffffe
    8000462c:	b44080e7          	jalr	-1212(ra) # 8000216c <_ZdlPv>
    80004630:	01813083          	ld	ra,24(sp)
    80004634:	01013403          	ld	s0,16(sp)
    80004638:	00813483          	ld	s1,8(sp)
    8000463c:	02010113          	addi	sp,sp,32
    80004640:	00008067          	ret

0000000080004644 <_ZN16ProducerKeyboradD1Ev>:
class ProducerKeyborad : public Thread {
    80004644:	ff010113          	addi	sp,sp,-16
    80004648:	00113423          	sd	ra,8(sp)
    8000464c:	00813023          	sd	s0,0(sp)
    80004650:	01010413          	addi	s0,sp,16
    80004654:	00007797          	auipc	a5,0x7
    80004658:	40478793          	addi	a5,a5,1028 # 8000ba58 <_ZTV16ProducerKeyborad+0x10>
    8000465c:	00f53023          	sd	a5,0(a0)
    80004660:	ffffe097          	auipc	ra,0xffffe
    80004664:	a4c080e7          	jalr	-1460(ra) # 800020ac <_ZN6ThreadD1Ev>
    80004668:	00813083          	ld	ra,8(sp)
    8000466c:	00013403          	ld	s0,0(sp)
    80004670:	01010113          	addi	sp,sp,16
    80004674:	00008067          	ret

0000000080004678 <_ZN16ProducerKeyboradD0Ev>:
    80004678:	fe010113          	addi	sp,sp,-32
    8000467c:	00113c23          	sd	ra,24(sp)
    80004680:	00813823          	sd	s0,16(sp)
    80004684:	00913423          	sd	s1,8(sp)
    80004688:	02010413          	addi	s0,sp,32
    8000468c:	00050493          	mv	s1,a0
    80004690:	00007797          	auipc	a5,0x7
    80004694:	3c878793          	addi	a5,a5,968 # 8000ba58 <_ZTV16ProducerKeyborad+0x10>
    80004698:	00f53023          	sd	a5,0(a0)
    8000469c:	ffffe097          	auipc	ra,0xffffe
    800046a0:	a10080e7          	jalr	-1520(ra) # 800020ac <_ZN6ThreadD1Ev>
    800046a4:	00048513          	mv	a0,s1
    800046a8:	ffffe097          	auipc	ra,0xffffe
    800046ac:	ac4080e7          	jalr	-1340(ra) # 8000216c <_ZdlPv>
    800046b0:	01813083          	ld	ra,24(sp)
    800046b4:	01013403          	ld	s0,16(sp)
    800046b8:	00813483          	ld	s1,8(sp)
    800046bc:	02010113          	addi	sp,sp,32
    800046c0:	00008067          	ret

00000000800046c4 <_ZN8ProducerD1Ev>:
class Producer : public Thread {
    800046c4:	ff010113          	addi	sp,sp,-16
    800046c8:	00113423          	sd	ra,8(sp)
    800046cc:	00813023          	sd	s0,0(sp)
    800046d0:	01010413          	addi	s0,sp,16
    800046d4:	00007797          	auipc	a5,0x7
    800046d8:	3ac78793          	addi	a5,a5,940 # 8000ba80 <_ZTV8Producer+0x10>
    800046dc:	00f53023          	sd	a5,0(a0)
    800046e0:	ffffe097          	auipc	ra,0xffffe
    800046e4:	9cc080e7          	jalr	-1588(ra) # 800020ac <_ZN6ThreadD1Ev>
    800046e8:	00813083          	ld	ra,8(sp)
    800046ec:	00013403          	ld	s0,0(sp)
    800046f0:	01010113          	addi	sp,sp,16
    800046f4:	00008067          	ret

00000000800046f8 <_ZN8ProducerD0Ev>:
    800046f8:	fe010113          	addi	sp,sp,-32
    800046fc:	00113c23          	sd	ra,24(sp)
    80004700:	00813823          	sd	s0,16(sp)
    80004704:	00913423          	sd	s1,8(sp)
    80004708:	02010413          	addi	s0,sp,32
    8000470c:	00050493          	mv	s1,a0
    80004710:	00007797          	auipc	a5,0x7
    80004714:	37078793          	addi	a5,a5,880 # 8000ba80 <_ZTV8Producer+0x10>
    80004718:	00f53023          	sd	a5,0(a0)
    8000471c:	ffffe097          	auipc	ra,0xffffe
    80004720:	990080e7          	jalr	-1648(ra) # 800020ac <_ZN6ThreadD1Ev>
    80004724:	00048513          	mv	a0,s1
    80004728:	ffffe097          	auipc	ra,0xffffe
    8000472c:	a44080e7          	jalr	-1468(ra) # 8000216c <_ZdlPv>
    80004730:	01813083          	ld	ra,24(sp)
    80004734:	01013403          	ld	s0,16(sp)
    80004738:	00813483          	ld	s1,8(sp)
    8000473c:	02010113          	addi	sp,sp,32
    80004740:	00008067          	ret

0000000080004744 <_ZN16ProducerKeyborad3runEv>:
    void run() override {
    80004744:	fe010113          	addi	sp,sp,-32
    80004748:	00113c23          	sd	ra,24(sp)
    8000474c:	00813823          	sd	s0,16(sp)
    80004750:	00913423          	sd	s1,8(sp)
    80004754:	02010413          	addi	s0,sp,32
    80004758:	00050493          	mv	s1,a0
        while ((key = getc()) != 0x1b) {
    8000475c:	ffffd097          	auipc	ra,0xffffd
    80004760:	1dc080e7          	jalr	476(ra) # 80001938 <_Z4getcv>
    80004764:	0005059b          	sext.w	a1,a0
    80004768:	01b00793          	li	a5,27
    8000476c:	00f58c63          	beq	a1,a5,80004784 <_ZN16ProducerKeyborad3runEv+0x40>
            td->buffer->put(key);
    80004770:	0204b783          	ld	a5,32(s1)
    80004774:	0087b503          	ld	a0,8(a5)
    80004778:	00001097          	auipc	ra,0x1
    8000477c:	36c080e7          	jalr	876(ra) # 80005ae4 <_ZN9BufferCPP3putEi>
        while ((key = getc()) != 0x1b) {
    80004780:	fddff06f          	j	8000475c <_ZN16ProducerKeyborad3runEv+0x18>
        threadEnd = 1;
    80004784:	00100793          	li	a5,1
    80004788:	00007717          	auipc	a4,0x7
    8000478c:	72f72823          	sw	a5,1840(a4) # 8000beb8 <_ZL9threadEnd>
        td->buffer->put('!');
    80004790:	0204b783          	ld	a5,32(s1)
    80004794:	02100593          	li	a1,33
    80004798:	0087b503          	ld	a0,8(a5)
    8000479c:	00001097          	auipc	ra,0x1
    800047a0:	348080e7          	jalr	840(ra) # 80005ae4 <_ZN9BufferCPP3putEi>
        td->sem->signal();
    800047a4:	0204b783          	ld	a5,32(s1)
    800047a8:	0107b503          	ld	a0,16(a5)
    800047ac:	ffffe097          	auipc	ra,0xffffe
    800047b0:	c58080e7          	jalr	-936(ra) # 80002404 <_ZN9Semaphore6signalEv>
    }
    800047b4:	01813083          	ld	ra,24(sp)
    800047b8:	01013403          	ld	s0,16(sp)
    800047bc:	00813483          	ld	s1,8(sp)
    800047c0:	02010113          	addi	sp,sp,32
    800047c4:	00008067          	ret

00000000800047c8 <_ZN8Producer3runEv>:
    void run() override {
    800047c8:	fe010113          	addi	sp,sp,-32
    800047cc:	00113c23          	sd	ra,24(sp)
    800047d0:	00813823          	sd	s0,16(sp)
    800047d4:	00913423          	sd	s1,8(sp)
    800047d8:	01213023          	sd	s2,0(sp)
    800047dc:	02010413          	addi	s0,sp,32
    800047e0:	00050493          	mv	s1,a0
        int i = 0;
    800047e4:	00000913          	li	s2,0
        while (!threadEnd) {
    800047e8:	00007797          	auipc	a5,0x7
    800047ec:	6d07a783          	lw	a5,1744(a5) # 8000beb8 <_ZL9threadEnd>
    800047f0:	04079263          	bnez	a5,80004834 <_ZN8Producer3runEv+0x6c>
            td->buffer->put(td->id + '0');
    800047f4:	0204b783          	ld	a5,32(s1)
    800047f8:	0007a583          	lw	a1,0(a5)
    800047fc:	0305859b          	addiw	a1,a1,48
    80004800:	0087b503          	ld	a0,8(a5)
    80004804:	00001097          	auipc	ra,0x1
    80004808:	2e0080e7          	jalr	736(ra) # 80005ae4 <_ZN9BufferCPP3putEi>
            i++;
    8000480c:	0019071b          	addiw	a4,s2,1
    80004810:	0007091b          	sext.w	s2,a4
            Thread::sleep((i + td->id) % 5);
    80004814:	0204b783          	ld	a5,32(s1)
    80004818:	0007a783          	lw	a5,0(a5)
    8000481c:	00e787bb          	addw	a5,a5,a4
    80004820:	00500513          	li	a0,5
    80004824:	02a7e53b          	remw	a0,a5,a0
    80004828:	ffffe097          	auipc	ra,0xffffe
    8000482c:	af4080e7          	jalr	-1292(ra) # 8000231c <_ZN6Thread5sleepEm>
        while (!threadEnd) {
    80004830:	fb9ff06f          	j	800047e8 <_ZN8Producer3runEv+0x20>
        td->sem->signal();
    80004834:	0204b783          	ld	a5,32(s1)
    80004838:	0107b503          	ld	a0,16(a5)
    8000483c:	ffffe097          	auipc	ra,0xffffe
    80004840:	bc8080e7          	jalr	-1080(ra) # 80002404 <_ZN9Semaphore6signalEv>
    }
    80004844:	01813083          	ld	ra,24(sp)
    80004848:	01013403          	ld	s0,16(sp)
    8000484c:	00813483          	ld	s1,8(sp)
    80004850:	00013903          	ld	s2,0(sp)
    80004854:	02010113          	addi	sp,sp,32
    80004858:	00008067          	ret

000000008000485c <_ZL9fibonaccim>:
static volatile bool finishedA = false;
static volatile bool finishedB = false;
static volatile bool finishedC = false;
static volatile bool finishedD = false;

static uint64 fibonacci(uint64 n) {
    8000485c:	fe010113          	addi	sp,sp,-32
    80004860:	00113c23          	sd	ra,24(sp)
    80004864:	00813823          	sd	s0,16(sp)
    80004868:	00913423          	sd	s1,8(sp)
    8000486c:	01213023          	sd	s2,0(sp)
    80004870:	02010413          	addi	s0,sp,32
    80004874:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    80004878:	00100793          	li	a5,1
    8000487c:	02a7f863          	bgeu	a5,a0,800048ac <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { thread_dispatch(); }
    80004880:	00a00793          	li	a5,10
    80004884:	02f577b3          	remu	a5,a0,a5
    80004888:	02078e63          	beqz	a5,800048c4 <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    8000488c:	fff48513          	addi	a0,s1,-1
    80004890:	00000097          	auipc	ra,0x0
    80004894:	fcc080e7          	jalr	-52(ra) # 8000485c <_ZL9fibonaccim>
    80004898:	00050913          	mv	s2,a0
    8000489c:	ffe48513          	addi	a0,s1,-2
    800048a0:	00000097          	auipc	ra,0x0
    800048a4:	fbc080e7          	jalr	-68(ra) # 8000485c <_ZL9fibonaccim>
    800048a8:	00a90533          	add	a0,s2,a0
}
    800048ac:	01813083          	ld	ra,24(sp)
    800048b0:	01013403          	ld	s0,16(sp)
    800048b4:	00813483          	ld	s1,8(sp)
    800048b8:	00013903          	ld	s2,0(sp)
    800048bc:	02010113          	addi	sp,sp,32
    800048c0:	00008067          	ret
    if (n % 10 == 0) { thread_dispatch(); }
    800048c4:	ffffd097          	auipc	ra,0xffffd
    800048c8:	e60080e7          	jalr	-416(ra) # 80001724 <_Z15thread_dispatchv>
    800048cc:	fc1ff06f          	j	8000488c <_ZL9fibonaccim+0x30>

00000000800048d0 <_ZL11workerBodyDPv>:
    printString("A finished!\n");
    finishedC = true;
    thread_dispatch();
}

static void workerBodyD(void* arg) {
    800048d0:	fe010113          	addi	sp,sp,-32
    800048d4:	00113c23          	sd	ra,24(sp)
    800048d8:	00813823          	sd	s0,16(sp)
    800048dc:	00913423          	sd	s1,8(sp)
    800048e0:	01213023          	sd	s2,0(sp)
    800048e4:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    800048e8:	00a00493          	li	s1,10
    800048ec:	0400006f          	j	8000492c <_ZL11workerBodyDPv+0x5c>
    for (; i < 13; i++) {
        printString("D: i="); printInt(i); printString("\n");
    800048f0:	00005517          	auipc	a0,0x5
    800048f4:	98850513          	addi	a0,a0,-1656 # 80009278 <CONSOLE_STATUS+0x268>
    800048f8:	00001097          	auipc	ra,0x1
    800048fc:	dc8080e7          	jalr	-568(ra) # 800056c0 <_Z11printStringPKc>
    80004900:	00000613          	li	a2,0
    80004904:	00a00593          	li	a1,10
    80004908:	00048513          	mv	a0,s1
    8000490c:	00001097          	auipc	ra,0x1
    80004910:	f64080e7          	jalr	-156(ra) # 80005870 <_Z8printIntiii>
    80004914:	00005517          	auipc	a0,0x5
    80004918:	b5450513          	addi	a0,a0,-1196 # 80009468 <CONSOLE_STATUS+0x458>
    8000491c:	00001097          	auipc	ra,0x1
    80004920:	da4080e7          	jalr	-604(ra) # 800056c0 <_Z11printStringPKc>
    for (; i < 13; i++) {
    80004924:	0014849b          	addiw	s1,s1,1
    80004928:	0ff4f493          	andi	s1,s1,255
    8000492c:	00c00793          	li	a5,12
    80004930:	fc97f0e3          	bgeu	a5,s1,800048f0 <_ZL11workerBodyDPv+0x20>
    }

    printString("D: dispatch\n");
    80004934:	00005517          	auipc	a0,0x5
    80004938:	94c50513          	addi	a0,a0,-1716 # 80009280 <CONSOLE_STATUS+0x270>
    8000493c:	00001097          	auipc	ra,0x1
    80004940:	d84080e7          	jalr	-636(ra) # 800056c0 <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    80004944:	00500313          	li	t1,5
    thread_dispatch();
    80004948:	ffffd097          	auipc	ra,0xffffd
    8000494c:	ddc080e7          	jalr	-548(ra) # 80001724 <_Z15thread_dispatchv>

    uint64 result = fibonacci(16);
    80004950:	01000513          	li	a0,16
    80004954:	00000097          	auipc	ra,0x0
    80004958:	f08080e7          	jalr	-248(ra) # 8000485c <_ZL9fibonaccim>
    8000495c:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    80004960:	00005517          	auipc	a0,0x5
    80004964:	93050513          	addi	a0,a0,-1744 # 80009290 <CONSOLE_STATUS+0x280>
    80004968:	00001097          	auipc	ra,0x1
    8000496c:	d58080e7          	jalr	-680(ra) # 800056c0 <_Z11printStringPKc>
    80004970:	00000613          	li	a2,0
    80004974:	00a00593          	li	a1,10
    80004978:	0009051b          	sext.w	a0,s2
    8000497c:	00001097          	auipc	ra,0x1
    80004980:	ef4080e7          	jalr	-268(ra) # 80005870 <_Z8printIntiii>
    80004984:	00005517          	auipc	a0,0x5
    80004988:	ae450513          	addi	a0,a0,-1308 # 80009468 <CONSOLE_STATUS+0x458>
    8000498c:	00001097          	auipc	ra,0x1
    80004990:	d34080e7          	jalr	-716(ra) # 800056c0 <_Z11printStringPKc>
    80004994:	0400006f          	j	800049d4 <_ZL11workerBodyDPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80004998:	00005517          	auipc	a0,0x5
    8000499c:	8e050513          	addi	a0,a0,-1824 # 80009278 <CONSOLE_STATUS+0x268>
    800049a0:	00001097          	auipc	ra,0x1
    800049a4:	d20080e7          	jalr	-736(ra) # 800056c0 <_Z11printStringPKc>
    800049a8:	00000613          	li	a2,0
    800049ac:	00a00593          	li	a1,10
    800049b0:	00048513          	mv	a0,s1
    800049b4:	00001097          	auipc	ra,0x1
    800049b8:	ebc080e7          	jalr	-324(ra) # 80005870 <_Z8printIntiii>
    800049bc:	00005517          	auipc	a0,0x5
    800049c0:	aac50513          	addi	a0,a0,-1364 # 80009468 <CONSOLE_STATUS+0x458>
    800049c4:	00001097          	auipc	ra,0x1
    800049c8:	cfc080e7          	jalr	-772(ra) # 800056c0 <_Z11printStringPKc>
    for (; i < 16; i++) {
    800049cc:	0014849b          	addiw	s1,s1,1
    800049d0:	0ff4f493          	andi	s1,s1,255
    800049d4:	00f00793          	li	a5,15
    800049d8:	fc97f0e3          	bgeu	a5,s1,80004998 <_ZL11workerBodyDPv+0xc8>
    }

    printString("D finished!\n");
    800049dc:	00005517          	auipc	a0,0x5
    800049e0:	8c450513          	addi	a0,a0,-1852 # 800092a0 <CONSOLE_STATUS+0x290>
    800049e4:	00001097          	auipc	ra,0x1
    800049e8:	cdc080e7          	jalr	-804(ra) # 800056c0 <_Z11printStringPKc>
    finishedD = true;
    800049ec:	00100793          	li	a5,1
    800049f0:	00007717          	auipc	a4,0x7
    800049f4:	4cf70c23          	sb	a5,1240(a4) # 8000bec8 <_ZL9finishedD>
    thread_dispatch();
    800049f8:	ffffd097          	auipc	ra,0xffffd
    800049fc:	d2c080e7          	jalr	-724(ra) # 80001724 <_Z15thread_dispatchv>
}
    80004a00:	01813083          	ld	ra,24(sp)
    80004a04:	01013403          	ld	s0,16(sp)
    80004a08:	00813483          	ld	s1,8(sp)
    80004a0c:	00013903          	ld	s2,0(sp)
    80004a10:	02010113          	addi	sp,sp,32
    80004a14:	00008067          	ret

0000000080004a18 <_ZL11workerBodyCPv>:
static void workerBodyC(void* arg) {
    80004a18:	fe010113          	addi	sp,sp,-32
    80004a1c:	00113c23          	sd	ra,24(sp)
    80004a20:	00813823          	sd	s0,16(sp)
    80004a24:	00913423          	sd	s1,8(sp)
    80004a28:	01213023          	sd	s2,0(sp)
    80004a2c:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    80004a30:	00000493          	li	s1,0
    80004a34:	0400006f          	j	80004a74 <_ZL11workerBodyCPv+0x5c>
        printString("C: i="); printInt(i); printString("\n");
    80004a38:	00005517          	auipc	a0,0x5
    80004a3c:	81050513          	addi	a0,a0,-2032 # 80009248 <CONSOLE_STATUS+0x238>
    80004a40:	00001097          	auipc	ra,0x1
    80004a44:	c80080e7          	jalr	-896(ra) # 800056c0 <_Z11printStringPKc>
    80004a48:	00000613          	li	a2,0
    80004a4c:	00a00593          	li	a1,10
    80004a50:	00048513          	mv	a0,s1
    80004a54:	00001097          	auipc	ra,0x1
    80004a58:	e1c080e7          	jalr	-484(ra) # 80005870 <_Z8printIntiii>
    80004a5c:	00005517          	auipc	a0,0x5
    80004a60:	a0c50513          	addi	a0,a0,-1524 # 80009468 <CONSOLE_STATUS+0x458>
    80004a64:	00001097          	auipc	ra,0x1
    80004a68:	c5c080e7          	jalr	-932(ra) # 800056c0 <_Z11printStringPKc>
    for (; i < 3; i++) {
    80004a6c:	0014849b          	addiw	s1,s1,1
    80004a70:	0ff4f493          	andi	s1,s1,255
    80004a74:	00200793          	li	a5,2
    80004a78:	fc97f0e3          	bgeu	a5,s1,80004a38 <_ZL11workerBodyCPv+0x20>
    printString("C: dispatch\n");
    80004a7c:	00004517          	auipc	a0,0x4
    80004a80:	7d450513          	addi	a0,a0,2004 # 80009250 <CONSOLE_STATUS+0x240>
    80004a84:	00001097          	auipc	ra,0x1
    80004a88:	c3c080e7          	jalr	-964(ra) # 800056c0 <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    80004a8c:	00700313          	li	t1,7
    thread_dispatch();
    80004a90:	ffffd097          	auipc	ra,0xffffd
    80004a94:	c94080e7          	jalr	-876(ra) # 80001724 <_Z15thread_dispatchv>
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    80004a98:	00030913          	mv	s2,t1
    printString("C: t1="); printInt(t1); printString("\n");
    80004a9c:	00004517          	auipc	a0,0x4
    80004aa0:	7c450513          	addi	a0,a0,1988 # 80009260 <CONSOLE_STATUS+0x250>
    80004aa4:	00001097          	auipc	ra,0x1
    80004aa8:	c1c080e7          	jalr	-996(ra) # 800056c0 <_Z11printStringPKc>
    80004aac:	00000613          	li	a2,0
    80004ab0:	00a00593          	li	a1,10
    80004ab4:	0009051b          	sext.w	a0,s2
    80004ab8:	00001097          	auipc	ra,0x1
    80004abc:	db8080e7          	jalr	-584(ra) # 80005870 <_Z8printIntiii>
    80004ac0:	00005517          	auipc	a0,0x5
    80004ac4:	9a850513          	addi	a0,a0,-1624 # 80009468 <CONSOLE_STATUS+0x458>
    80004ac8:	00001097          	auipc	ra,0x1
    80004acc:	bf8080e7          	jalr	-1032(ra) # 800056c0 <_Z11printStringPKc>
    uint64 result = fibonacci(12);
    80004ad0:	00c00513          	li	a0,12
    80004ad4:	00000097          	auipc	ra,0x0
    80004ad8:	d88080e7          	jalr	-632(ra) # 8000485c <_ZL9fibonaccim>
    80004adc:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    80004ae0:	00004517          	auipc	a0,0x4
    80004ae4:	78850513          	addi	a0,a0,1928 # 80009268 <CONSOLE_STATUS+0x258>
    80004ae8:	00001097          	auipc	ra,0x1
    80004aec:	bd8080e7          	jalr	-1064(ra) # 800056c0 <_Z11printStringPKc>
    80004af0:	00000613          	li	a2,0
    80004af4:	00a00593          	li	a1,10
    80004af8:	0009051b          	sext.w	a0,s2
    80004afc:	00001097          	auipc	ra,0x1
    80004b00:	d74080e7          	jalr	-652(ra) # 80005870 <_Z8printIntiii>
    80004b04:	00005517          	auipc	a0,0x5
    80004b08:	96450513          	addi	a0,a0,-1692 # 80009468 <CONSOLE_STATUS+0x458>
    80004b0c:	00001097          	auipc	ra,0x1
    80004b10:	bb4080e7          	jalr	-1100(ra) # 800056c0 <_Z11printStringPKc>
    80004b14:	0400006f          	j	80004b54 <_ZL11workerBodyCPv+0x13c>
        printString("C: i="); printInt(i); printString("\n");
    80004b18:	00004517          	auipc	a0,0x4
    80004b1c:	73050513          	addi	a0,a0,1840 # 80009248 <CONSOLE_STATUS+0x238>
    80004b20:	00001097          	auipc	ra,0x1
    80004b24:	ba0080e7          	jalr	-1120(ra) # 800056c0 <_Z11printStringPKc>
    80004b28:	00000613          	li	a2,0
    80004b2c:	00a00593          	li	a1,10
    80004b30:	00048513          	mv	a0,s1
    80004b34:	00001097          	auipc	ra,0x1
    80004b38:	d3c080e7          	jalr	-708(ra) # 80005870 <_Z8printIntiii>
    80004b3c:	00005517          	auipc	a0,0x5
    80004b40:	92c50513          	addi	a0,a0,-1748 # 80009468 <CONSOLE_STATUS+0x458>
    80004b44:	00001097          	auipc	ra,0x1
    80004b48:	b7c080e7          	jalr	-1156(ra) # 800056c0 <_Z11printStringPKc>
    for (; i < 6; i++) {
    80004b4c:	0014849b          	addiw	s1,s1,1
    80004b50:	0ff4f493          	andi	s1,s1,255
    80004b54:	00500793          	li	a5,5
    80004b58:	fc97f0e3          	bgeu	a5,s1,80004b18 <_ZL11workerBodyCPv+0x100>
    printString("A finished!\n");
    80004b5c:	00004517          	auipc	a0,0x4
    80004b60:	6c450513          	addi	a0,a0,1732 # 80009220 <CONSOLE_STATUS+0x210>
    80004b64:	00001097          	auipc	ra,0x1
    80004b68:	b5c080e7          	jalr	-1188(ra) # 800056c0 <_Z11printStringPKc>
    finishedC = true;
    80004b6c:	00100793          	li	a5,1
    80004b70:	00007717          	auipc	a4,0x7
    80004b74:	34f70ca3          	sb	a5,857(a4) # 8000bec9 <_ZL9finishedC>
    thread_dispatch();
    80004b78:	ffffd097          	auipc	ra,0xffffd
    80004b7c:	bac080e7          	jalr	-1108(ra) # 80001724 <_Z15thread_dispatchv>
}
    80004b80:	01813083          	ld	ra,24(sp)
    80004b84:	01013403          	ld	s0,16(sp)
    80004b88:	00813483          	ld	s1,8(sp)
    80004b8c:	00013903          	ld	s2,0(sp)
    80004b90:	02010113          	addi	sp,sp,32
    80004b94:	00008067          	ret

0000000080004b98 <_ZL11workerBodyBPv>:
static void workerBodyB(void* arg) {
    80004b98:	fe010113          	addi	sp,sp,-32
    80004b9c:	00113c23          	sd	ra,24(sp)
    80004ba0:	00813823          	sd	s0,16(sp)
    80004ba4:	00913423          	sd	s1,8(sp)
    80004ba8:	01213023          	sd	s2,0(sp)
    80004bac:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++) {
    80004bb0:	00000913          	li	s2,0
    80004bb4:	0380006f          	j	80004bec <_ZL11workerBodyBPv+0x54>
            thread_dispatch();
    80004bb8:	ffffd097          	auipc	ra,0xffffd
    80004bbc:	b6c080e7          	jalr	-1172(ra) # 80001724 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    80004bc0:	00148493          	addi	s1,s1,1
    80004bc4:	000027b7          	lui	a5,0x2
    80004bc8:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80004bcc:	0097ee63          	bltu	a5,s1,80004be8 <_ZL11workerBodyBPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80004bd0:	00000713          	li	a4,0
    80004bd4:	000077b7          	lui	a5,0x7
    80004bd8:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80004bdc:	fce7eee3          	bltu	a5,a4,80004bb8 <_ZL11workerBodyBPv+0x20>
    80004be0:	00170713          	addi	a4,a4,1
    80004be4:	ff1ff06f          	j	80004bd4 <_ZL11workerBodyBPv+0x3c>
    for (uint64 i = 0; i < 16; i++) {
    80004be8:	00190913          	addi	s2,s2,1
    80004bec:	00f00793          	li	a5,15
    80004bf0:	0527e063          	bltu	a5,s2,80004c30 <_ZL11workerBodyBPv+0x98>
        printString("B: i="); printInt(i); printString("\n");
    80004bf4:	00004517          	auipc	a0,0x4
    80004bf8:	63c50513          	addi	a0,a0,1596 # 80009230 <CONSOLE_STATUS+0x220>
    80004bfc:	00001097          	auipc	ra,0x1
    80004c00:	ac4080e7          	jalr	-1340(ra) # 800056c0 <_Z11printStringPKc>
    80004c04:	00000613          	li	a2,0
    80004c08:	00a00593          	li	a1,10
    80004c0c:	0009051b          	sext.w	a0,s2
    80004c10:	00001097          	auipc	ra,0x1
    80004c14:	c60080e7          	jalr	-928(ra) # 80005870 <_Z8printIntiii>
    80004c18:	00005517          	auipc	a0,0x5
    80004c1c:	85050513          	addi	a0,a0,-1968 # 80009468 <CONSOLE_STATUS+0x458>
    80004c20:	00001097          	auipc	ra,0x1
    80004c24:	aa0080e7          	jalr	-1376(ra) # 800056c0 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80004c28:	00000493          	li	s1,0
    80004c2c:	f99ff06f          	j	80004bc4 <_ZL11workerBodyBPv+0x2c>
    printString("B finished!\n");
    80004c30:	00004517          	auipc	a0,0x4
    80004c34:	60850513          	addi	a0,a0,1544 # 80009238 <CONSOLE_STATUS+0x228>
    80004c38:	00001097          	auipc	ra,0x1
    80004c3c:	a88080e7          	jalr	-1400(ra) # 800056c0 <_Z11printStringPKc>
    finishedB = true;
    80004c40:	00100793          	li	a5,1
    80004c44:	00007717          	auipc	a4,0x7
    80004c48:	28f70323          	sb	a5,646(a4) # 8000beca <_ZL9finishedB>
    thread_dispatch();
    80004c4c:	ffffd097          	auipc	ra,0xffffd
    80004c50:	ad8080e7          	jalr	-1320(ra) # 80001724 <_Z15thread_dispatchv>
}
    80004c54:	01813083          	ld	ra,24(sp)
    80004c58:	01013403          	ld	s0,16(sp)
    80004c5c:	00813483          	ld	s1,8(sp)
    80004c60:	00013903          	ld	s2,0(sp)
    80004c64:	02010113          	addi	sp,sp,32
    80004c68:	00008067          	ret

0000000080004c6c <_ZL11workerBodyAPv>:
static void workerBodyA(void* arg) {
    80004c6c:	fe010113          	addi	sp,sp,-32
    80004c70:	00113c23          	sd	ra,24(sp)
    80004c74:	00813823          	sd	s0,16(sp)
    80004c78:	00913423          	sd	s1,8(sp)
    80004c7c:	01213023          	sd	s2,0(sp)
    80004c80:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++) {
    80004c84:	00000913          	li	s2,0
    80004c88:	0380006f          	j	80004cc0 <_ZL11workerBodyAPv+0x54>
            thread_dispatch();
    80004c8c:	ffffd097          	auipc	ra,0xffffd
    80004c90:	a98080e7          	jalr	-1384(ra) # 80001724 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    80004c94:	00148493          	addi	s1,s1,1
    80004c98:	000027b7          	lui	a5,0x2
    80004c9c:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80004ca0:	0097ee63          	bltu	a5,s1,80004cbc <_ZL11workerBodyAPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80004ca4:	00000713          	li	a4,0
    80004ca8:	000077b7          	lui	a5,0x7
    80004cac:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80004cb0:	fce7eee3          	bltu	a5,a4,80004c8c <_ZL11workerBodyAPv+0x20>
    80004cb4:	00170713          	addi	a4,a4,1
    80004cb8:	ff1ff06f          	j	80004ca8 <_ZL11workerBodyAPv+0x3c>
    for (uint64 i = 0; i < 10; i++) {
    80004cbc:	00190913          	addi	s2,s2,1
    80004cc0:	00900793          	li	a5,9
    80004cc4:	0527e063          	bltu	a5,s2,80004d04 <_ZL11workerBodyAPv+0x98>
        printString("A: i="); printInt(i); printString("\n");
    80004cc8:	00004517          	auipc	a0,0x4
    80004ccc:	55050513          	addi	a0,a0,1360 # 80009218 <CONSOLE_STATUS+0x208>
    80004cd0:	00001097          	auipc	ra,0x1
    80004cd4:	9f0080e7          	jalr	-1552(ra) # 800056c0 <_Z11printStringPKc>
    80004cd8:	00000613          	li	a2,0
    80004cdc:	00a00593          	li	a1,10
    80004ce0:	0009051b          	sext.w	a0,s2
    80004ce4:	00001097          	auipc	ra,0x1
    80004ce8:	b8c080e7          	jalr	-1140(ra) # 80005870 <_Z8printIntiii>
    80004cec:	00004517          	auipc	a0,0x4
    80004cf0:	77c50513          	addi	a0,a0,1916 # 80009468 <CONSOLE_STATUS+0x458>
    80004cf4:	00001097          	auipc	ra,0x1
    80004cf8:	9cc080e7          	jalr	-1588(ra) # 800056c0 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    80004cfc:	00000493          	li	s1,0
    80004d00:	f99ff06f          	j	80004c98 <_ZL11workerBodyAPv+0x2c>
    printString("A finished!\n");
    80004d04:	00004517          	auipc	a0,0x4
    80004d08:	51c50513          	addi	a0,a0,1308 # 80009220 <CONSOLE_STATUS+0x210>
    80004d0c:	00001097          	auipc	ra,0x1
    80004d10:	9b4080e7          	jalr	-1612(ra) # 800056c0 <_Z11printStringPKc>
    finishedA = true;
    80004d14:	00100793          	li	a5,1
    80004d18:	00007717          	auipc	a4,0x7
    80004d1c:	1af709a3          	sb	a5,435(a4) # 8000becb <_ZL9finishedA>
}
    80004d20:	01813083          	ld	ra,24(sp)
    80004d24:	01013403          	ld	s0,16(sp)
    80004d28:	00813483          	ld	s1,8(sp)
    80004d2c:	00013903          	ld	s2,0(sp)
    80004d30:	02010113          	addi	sp,sp,32
    80004d34:	00008067          	ret

0000000080004d38 <_Z18Threads_C_API_testv>:


void Threads_C_API_test() {
    80004d38:	fd010113          	addi	sp,sp,-48
    80004d3c:	02113423          	sd	ra,40(sp)
    80004d40:	02813023          	sd	s0,32(sp)
    80004d44:	03010413          	addi	s0,sp,48
    thread_t threads[4];
    thread_create(&threads[0], workerBodyA, nullptr);
    80004d48:	00000613          	li	a2,0
    80004d4c:	00000597          	auipc	a1,0x0
    80004d50:	f2058593          	addi	a1,a1,-224 # 80004c6c <_ZL11workerBodyAPv>
    80004d54:	fd040513          	addi	a0,s0,-48
    80004d58:	ffffd097          	auipc	ra,0xffffd
    80004d5c:	914080e7          	jalr	-1772(ra) # 8000166c <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadA created\n");
    80004d60:	00004517          	auipc	a0,0x4
    80004d64:	55050513          	addi	a0,a0,1360 # 800092b0 <CONSOLE_STATUS+0x2a0>
    80004d68:	00001097          	auipc	ra,0x1
    80004d6c:	958080e7          	jalr	-1704(ra) # 800056c0 <_Z11printStringPKc>

    thread_create(&threads[1], workerBodyB, nullptr);
    80004d70:	00000613          	li	a2,0
    80004d74:	00000597          	auipc	a1,0x0
    80004d78:	e2458593          	addi	a1,a1,-476 # 80004b98 <_ZL11workerBodyBPv>
    80004d7c:	fd840513          	addi	a0,s0,-40
    80004d80:	ffffd097          	auipc	ra,0xffffd
    80004d84:	8ec080e7          	jalr	-1812(ra) # 8000166c <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadB created\n");
    80004d88:	00004517          	auipc	a0,0x4
    80004d8c:	54050513          	addi	a0,a0,1344 # 800092c8 <CONSOLE_STATUS+0x2b8>
    80004d90:	00001097          	auipc	ra,0x1
    80004d94:	930080e7          	jalr	-1744(ra) # 800056c0 <_Z11printStringPKc>

    thread_create(&threads[2], workerBodyC, nullptr);
    80004d98:	00000613          	li	a2,0
    80004d9c:	00000597          	auipc	a1,0x0
    80004da0:	c7c58593          	addi	a1,a1,-900 # 80004a18 <_ZL11workerBodyCPv>
    80004da4:	fe040513          	addi	a0,s0,-32
    80004da8:	ffffd097          	auipc	ra,0xffffd
    80004dac:	8c4080e7          	jalr	-1852(ra) # 8000166c <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadC created\n");
    80004db0:	00004517          	auipc	a0,0x4
    80004db4:	53050513          	addi	a0,a0,1328 # 800092e0 <CONSOLE_STATUS+0x2d0>
    80004db8:	00001097          	auipc	ra,0x1
    80004dbc:	908080e7          	jalr	-1784(ra) # 800056c0 <_Z11printStringPKc>

    thread_create(&threads[3], workerBodyD, nullptr);
    80004dc0:	00000613          	li	a2,0
    80004dc4:	00000597          	auipc	a1,0x0
    80004dc8:	b0c58593          	addi	a1,a1,-1268 # 800048d0 <_ZL11workerBodyDPv>
    80004dcc:	fe840513          	addi	a0,s0,-24
    80004dd0:	ffffd097          	auipc	ra,0xffffd
    80004dd4:	89c080e7          	jalr	-1892(ra) # 8000166c <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadD created\n");
    80004dd8:	00004517          	auipc	a0,0x4
    80004ddc:	52050513          	addi	a0,a0,1312 # 800092f8 <CONSOLE_STATUS+0x2e8>
    80004de0:	00001097          	auipc	ra,0x1
    80004de4:	8e0080e7          	jalr	-1824(ra) # 800056c0 <_Z11printStringPKc>
    80004de8:	00c0006f          	j	80004df4 <_Z18Threads_C_API_testv+0xbc>

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        thread_dispatch();
    80004dec:	ffffd097          	auipc	ra,0xffffd
    80004df0:	938080e7          	jalr	-1736(ra) # 80001724 <_Z15thread_dispatchv>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    80004df4:	00007797          	auipc	a5,0x7
    80004df8:	0d77c783          	lbu	a5,215(a5) # 8000becb <_ZL9finishedA>
    80004dfc:	fe0788e3          	beqz	a5,80004dec <_Z18Threads_C_API_testv+0xb4>
    80004e00:	00007797          	auipc	a5,0x7
    80004e04:	0ca7c783          	lbu	a5,202(a5) # 8000beca <_ZL9finishedB>
    80004e08:	fe0782e3          	beqz	a5,80004dec <_Z18Threads_C_API_testv+0xb4>
    80004e0c:	00007797          	auipc	a5,0x7
    80004e10:	0bd7c783          	lbu	a5,189(a5) # 8000bec9 <_ZL9finishedC>
    80004e14:	fc078ce3          	beqz	a5,80004dec <_Z18Threads_C_API_testv+0xb4>
    80004e18:	00007797          	auipc	a5,0x7
    80004e1c:	0b07c783          	lbu	a5,176(a5) # 8000bec8 <_ZL9finishedD>
    80004e20:	fc0786e3          	beqz	a5,80004dec <_Z18Threads_C_API_testv+0xb4>
    }

}
    80004e24:	02813083          	ld	ra,40(sp)
    80004e28:	02013403          	ld	s0,32(sp)
    80004e2c:	03010113          	addi	sp,sp,48
    80004e30:	00008067          	ret

0000000080004e34 <_ZN16ProducerKeyboard16producerKeyboardEPv>:
    void run() override {
        producerKeyboard(td);
    }
};

void ProducerKeyboard::producerKeyboard(void *arg) {
    80004e34:	fd010113          	addi	sp,sp,-48
    80004e38:	02113423          	sd	ra,40(sp)
    80004e3c:	02813023          	sd	s0,32(sp)
    80004e40:	00913c23          	sd	s1,24(sp)
    80004e44:	01213823          	sd	s2,16(sp)
    80004e48:	01313423          	sd	s3,8(sp)
    80004e4c:	03010413          	addi	s0,sp,48
    80004e50:	00050993          	mv	s3,a0
    80004e54:	00058493          	mv	s1,a1
    struct thread_data *data = (struct thread_data *) arg;

    int key;
    int i = 0;
    80004e58:	00000913          	li	s2,0
    80004e5c:	00c0006f          	j	80004e68 <_ZN16ProducerKeyboard16producerKeyboardEPv+0x34>
    while ((key = getc()) != 0x1b) {
        data->buffer->put(key);
        i++;

        if (i % (10 * data->id) == 0) {
            Thread::dispatch();
    80004e60:	ffffd097          	auipc	ra,0xffffd
    80004e64:	494080e7          	jalr	1172(ra) # 800022f4 <_ZN6Thread8dispatchEv>
    while ((key = getc()) != 0x1b) {
    80004e68:	ffffd097          	auipc	ra,0xffffd
    80004e6c:	ad0080e7          	jalr	-1328(ra) # 80001938 <_Z4getcv>
    80004e70:	0005059b          	sext.w	a1,a0
    80004e74:	01b00793          	li	a5,27
    80004e78:	02f58a63          	beq	a1,a5,80004eac <_ZN16ProducerKeyboard16producerKeyboardEPv+0x78>
        data->buffer->put(key);
    80004e7c:	0084b503          	ld	a0,8(s1)
    80004e80:	00001097          	auipc	ra,0x1
    80004e84:	c64080e7          	jalr	-924(ra) # 80005ae4 <_ZN9BufferCPP3putEi>
        i++;
    80004e88:	0019071b          	addiw	a4,s2,1
    80004e8c:	0007091b          	sext.w	s2,a4
        if (i % (10 * data->id) == 0) {
    80004e90:	0004a683          	lw	a3,0(s1)
    80004e94:	0026979b          	slliw	a5,a3,0x2
    80004e98:	00d787bb          	addw	a5,a5,a3
    80004e9c:	0017979b          	slliw	a5,a5,0x1
    80004ea0:	02f767bb          	remw	a5,a4,a5
    80004ea4:	fc0792e3          	bnez	a5,80004e68 <_ZN16ProducerKeyboard16producerKeyboardEPv+0x34>
    80004ea8:	fb9ff06f          	j	80004e60 <_ZN16ProducerKeyboard16producerKeyboardEPv+0x2c>
        }
    }

    threadEnd = 1;
    80004eac:	00100793          	li	a5,1
    80004eb0:	00007717          	auipc	a4,0x7
    80004eb4:	02f72023          	sw	a5,32(a4) # 8000bed0 <_ZL9threadEnd>
    td->buffer->put('!');
    80004eb8:	0209b783          	ld	a5,32(s3)
    80004ebc:	02100593          	li	a1,33
    80004ec0:	0087b503          	ld	a0,8(a5)
    80004ec4:	00001097          	auipc	ra,0x1
    80004ec8:	c20080e7          	jalr	-992(ra) # 80005ae4 <_ZN9BufferCPP3putEi>

    data->wait->signal();
    80004ecc:	0104b503          	ld	a0,16(s1)
    80004ed0:	ffffd097          	auipc	ra,0xffffd
    80004ed4:	534080e7          	jalr	1332(ra) # 80002404 <_ZN9Semaphore6signalEv>
}
    80004ed8:	02813083          	ld	ra,40(sp)
    80004edc:	02013403          	ld	s0,32(sp)
    80004ee0:	01813483          	ld	s1,24(sp)
    80004ee4:	01013903          	ld	s2,16(sp)
    80004ee8:	00813983          	ld	s3,8(sp)
    80004eec:	03010113          	addi	sp,sp,48
    80004ef0:	00008067          	ret

0000000080004ef4 <_ZN12ProducerSync8producerEPv>:
    void run() override {
        producer(td);
    }
};

void ProducerSync::producer(void *arg) {
    80004ef4:	fe010113          	addi	sp,sp,-32
    80004ef8:	00113c23          	sd	ra,24(sp)
    80004efc:	00813823          	sd	s0,16(sp)
    80004f00:	00913423          	sd	s1,8(sp)
    80004f04:	01213023          	sd	s2,0(sp)
    80004f08:	02010413          	addi	s0,sp,32
    80004f0c:	00058493          	mv	s1,a1
    struct thread_data *data = (struct thread_data *) arg;

    int i = 0;
    80004f10:	00000913          	li	s2,0
    80004f14:	00c0006f          	j	80004f20 <_ZN12ProducerSync8producerEPv+0x2c>
    while (!threadEnd) {
        data->buffer->put(data->id + '0');
        i++;

        if (i % (10 * data->id) == 0) {
            Thread::dispatch();
    80004f18:	ffffd097          	auipc	ra,0xffffd
    80004f1c:	3dc080e7          	jalr	988(ra) # 800022f4 <_ZN6Thread8dispatchEv>
    while (!threadEnd) {
    80004f20:	00007797          	auipc	a5,0x7
    80004f24:	fb07a783          	lw	a5,-80(a5) # 8000bed0 <_ZL9threadEnd>
    80004f28:	02079e63          	bnez	a5,80004f64 <_ZN12ProducerSync8producerEPv+0x70>
        data->buffer->put(data->id + '0');
    80004f2c:	0004a583          	lw	a1,0(s1)
    80004f30:	0305859b          	addiw	a1,a1,48
    80004f34:	0084b503          	ld	a0,8(s1)
    80004f38:	00001097          	auipc	ra,0x1
    80004f3c:	bac080e7          	jalr	-1108(ra) # 80005ae4 <_ZN9BufferCPP3putEi>
        i++;
    80004f40:	0019071b          	addiw	a4,s2,1
    80004f44:	0007091b          	sext.w	s2,a4
        if (i % (10 * data->id) == 0) {
    80004f48:	0004a683          	lw	a3,0(s1)
    80004f4c:	0026979b          	slliw	a5,a3,0x2
    80004f50:	00d787bb          	addw	a5,a5,a3
    80004f54:	0017979b          	slliw	a5,a5,0x1
    80004f58:	02f767bb          	remw	a5,a4,a5
    80004f5c:	fc0792e3          	bnez	a5,80004f20 <_ZN12ProducerSync8producerEPv+0x2c>
    80004f60:	fb9ff06f          	j	80004f18 <_ZN12ProducerSync8producerEPv+0x24>
        }
    }

    data->wait->signal();
    80004f64:	0104b503          	ld	a0,16(s1)
    80004f68:	ffffd097          	auipc	ra,0xffffd
    80004f6c:	49c080e7          	jalr	1180(ra) # 80002404 <_ZN9Semaphore6signalEv>
}
    80004f70:	01813083          	ld	ra,24(sp)
    80004f74:	01013403          	ld	s0,16(sp)
    80004f78:	00813483          	ld	s1,8(sp)
    80004f7c:	00013903          	ld	s2,0(sp)
    80004f80:	02010113          	addi	sp,sp,32
    80004f84:	00008067          	ret

0000000080004f88 <_ZN12ConsumerSync8consumerEPv>:
    void run() override {
        consumer(td);
    }
};

void ConsumerSync::consumer(void *arg) {
    80004f88:	fd010113          	addi	sp,sp,-48
    80004f8c:	02113423          	sd	ra,40(sp)
    80004f90:	02813023          	sd	s0,32(sp)
    80004f94:	00913c23          	sd	s1,24(sp)
    80004f98:	01213823          	sd	s2,16(sp)
    80004f9c:	01313423          	sd	s3,8(sp)
    80004fa0:	01413023          	sd	s4,0(sp)
    80004fa4:	03010413          	addi	s0,sp,48
    80004fa8:	00050993          	mv	s3,a0
    80004fac:	00058913          	mv	s2,a1
    struct thread_data *data = (struct thread_data *) arg;

    int i = 0;
    80004fb0:	00000a13          	li	s4,0
    80004fb4:	01c0006f          	j	80004fd0 <_ZN12ConsumerSync8consumerEPv+0x48>
        i++;

        putc(key);

        if (i % (5 * data->id) == 0) {
            Thread::dispatch();
    80004fb8:	ffffd097          	auipc	ra,0xffffd
    80004fbc:	33c080e7          	jalr	828(ra) # 800022f4 <_ZN6Thread8dispatchEv>
    80004fc0:	0500006f          	j	80005010 <_ZN12ConsumerSync8consumerEPv+0x88>
        }

        if (i % 80 == 0) {
            putc('\n');
    80004fc4:	00a00513          	li	a0,10
    80004fc8:	ffffd097          	auipc	ra,0xffffd
    80004fcc:	94c080e7          	jalr	-1716(ra) # 80001914 <_Z4putcc>
    while (!threadEnd) {
    80004fd0:	00007797          	auipc	a5,0x7
    80004fd4:	f007a783          	lw	a5,-256(a5) # 8000bed0 <_ZL9threadEnd>
    80004fd8:	06079263          	bnez	a5,8000503c <_ZN12ConsumerSync8consumerEPv+0xb4>
        int key = data->buffer->get();
    80004fdc:	00893503          	ld	a0,8(s2)
    80004fe0:	00001097          	auipc	ra,0x1
    80004fe4:	b94080e7          	jalr	-1132(ra) # 80005b74 <_ZN9BufferCPP3getEv>
        i++;
    80004fe8:	001a049b          	addiw	s1,s4,1
    80004fec:	00048a1b          	sext.w	s4,s1
        putc(key);
    80004ff0:	0ff57513          	andi	a0,a0,255
    80004ff4:	ffffd097          	auipc	ra,0xffffd
    80004ff8:	920080e7          	jalr	-1760(ra) # 80001914 <_Z4putcc>
        if (i % (5 * data->id) == 0) {
    80004ffc:	00092703          	lw	a4,0(s2)
    80005000:	0027179b          	slliw	a5,a4,0x2
    80005004:	00e787bb          	addw	a5,a5,a4
    80005008:	02f4e7bb          	remw	a5,s1,a5
    8000500c:	fa0786e3          	beqz	a5,80004fb8 <_ZN12ConsumerSync8consumerEPv+0x30>
        if (i % 80 == 0) {
    80005010:	05000793          	li	a5,80
    80005014:	02f4e4bb          	remw	s1,s1,a5
    80005018:	fa049ce3          	bnez	s1,80004fd0 <_ZN12ConsumerSync8consumerEPv+0x48>
    8000501c:	fa9ff06f          	j	80004fc4 <_ZN12ConsumerSync8consumerEPv+0x3c>
        }
    }


    while (td->buffer->getCnt() > 0) {
        int key = td->buffer->get();
    80005020:	0209b783          	ld	a5,32(s3)
    80005024:	0087b503          	ld	a0,8(a5)
    80005028:	00001097          	auipc	ra,0x1
    8000502c:	b4c080e7          	jalr	-1204(ra) # 80005b74 <_ZN9BufferCPP3getEv>
        Console::putc(key);
    80005030:	0ff57513          	andi	a0,a0,255
    80005034:	ffffd097          	auipc	ra,0xffffd
    80005038:	1f0080e7          	jalr	496(ra) # 80002224 <_ZN7Console4putcEc>
    while (td->buffer->getCnt() > 0) {
    8000503c:	0209b783          	ld	a5,32(s3)
    80005040:	0087b503          	ld	a0,8(a5)
    80005044:	00001097          	auipc	ra,0x1
    80005048:	bbc080e7          	jalr	-1092(ra) # 80005c00 <_ZN9BufferCPP6getCntEv>
    8000504c:	fca04ae3          	bgtz	a0,80005020 <_ZN12ConsumerSync8consumerEPv+0x98>
    }

    data->wait->signal();
    80005050:	01093503          	ld	a0,16(s2)
    80005054:	ffffd097          	auipc	ra,0xffffd
    80005058:	3b0080e7          	jalr	944(ra) # 80002404 <_ZN9Semaphore6signalEv>
}
    8000505c:	02813083          	ld	ra,40(sp)
    80005060:	02013403          	ld	s0,32(sp)
    80005064:	01813483          	ld	s1,24(sp)
    80005068:	01013903          	ld	s2,16(sp)
    8000506c:	00813983          	ld	s3,8(sp)
    80005070:	00013a03          	ld	s4,0(sp)
    80005074:	03010113          	addi	sp,sp,48
    80005078:	00008067          	ret

000000008000507c <_Z29producerConsumer_CPP_Sync_APIv>:

void producerConsumer_CPP_Sync_API() {
    8000507c:	f8010113          	addi	sp,sp,-128
    80005080:	06113c23          	sd	ra,120(sp)
    80005084:	06813823          	sd	s0,112(sp)
    80005088:	06913423          	sd	s1,104(sp)
    8000508c:	07213023          	sd	s2,96(sp)
    80005090:	05313c23          	sd	s3,88(sp)
    80005094:	05413823          	sd	s4,80(sp)
    80005098:	05513423          	sd	s5,72(sp)
    8000509c:	05613023          	sd	s6,64(sp)
    800050a0:	03713c23          	sd	s7,56(sp)
    800050a4:	03813823          	sd	s8,48(sp)
    800050a8:	03913423          	sd	s9,40(sp)
    800050ac:	08010413          	addi	s0,sp,128
    for (int i = 0; i < threadNum; i++) {
        delete threads[i];
    }
    delete consumerThread;
    delete waitForAll;
    delete buffer;
    800050b0:	00010b93          	mv	s7,sp
    printString("Unesite broj proizvodjaca?\n");
    800050b4:	00004517          	auipc	a0,0x4
    800050b8:	07c50513          	addi	a0,a0,124 # 80009130 <CONSOLE_STATUS+0x120>
    800050bc:	00000097          	auipc	ra,0x0
    800050c0:	604080e7          	jalr	1540(ra) # 800056c0 <_Z11printStringPKc>
    getString(input, 30);
    800050c4:	01e00593          	li	a1,30
    800050c8:	f8040493          	addi	s1,s0,-128
    800050cc:	00048513          	mv	a0,s1
    800050d0:	00000097          	auipc	ra,0x0
    800050d4:	678080e7          	jalr	1656(ra) # 80005748 <_Z9getStringPci>
    threadNum = stringToInt(input);
    800050d8:	00048513          	mv	a0,s1
    800050dc:	00000097          	auipc	ra,0x0
    800050e0:	744080e7          	jalr	1860(ra) # 80005820 <_Z11stringToIntPKc>
    800050e4:	00050913          	mv	s2,a0
    printString("Unesite velicinu bafera?\n");
    800050e8:	00004517          	auipc	a0,0x4
    800050ec:	06850513          	addi	a0,a0,104 # 80009150 <CONSOLE_STATUS+0x140>
    800050f0:	00000097          	auipc	ra,0x0
    800050f4:	5d0080e7          	jalr	1488(ra) # 800056c0 <_Z11printStringPKc>
    getString(input, 30);
    800050f8:	01e00593          	li	a1,30
    800050fc:	00048513          	mv	a0,s1
    80005100:	00000097          	auipc	ra,0x0
    80005104:	648080e7          	jalr	1608(ra) # 80005748 <_Z9getStringPci>
    n = stringToInt(input);
    80005108:	00048513          	mv	a0,s1
    8000510c:	00000097          	auipc	ra,0x0
    80005110:	714080e7          	jalr	1812(ra) # 80005820 <_Z11stringToIntPKc>
    80005114:	00050493          	mv	s1,a0
    printString("Broj proizvodjaca "); printInt(threadNum);
    80005118:	00004517          	auipc	a0,0x4
    8000511c:	05850513          	addi	a0,a0,88 # 80009170 <CONSOLE_STATUS+0x160>
    80005120:	00000097          	auipc	ra,0x0
    80005124:	5a0080e7          	jalr	1440(ra) # 800056c0 <_Z11printStringPKc>
    80005128:	00000613          	li	a2,0
    8000512c:	00a00593          	li	a1,10
    80005130:	00090513          	mv	a0,s2
    80005134:	00000097          	auipc	ra,0x0
    80005138:	73c080e7          	jalr	1852(ra) # 80005870 <_Z8printIntiii>
    printString(" i velicina bafera "); printInt(n);
    8000513c:	00004517          	auipc	a0,0x4
    80005140:	04c50513          	addi	a0,a0,76 # 80009188 <CONSOLE_STATUS+0x178>
    80005144:	00000097          	auipc	ra,0x0
    80005148:	57c080e7          	jalr	1404(ra) # 800056c0 <_Z11printStringPKc>
    8000514c:	00000613          	li	a2,0
    80005150:	00a00593          	li	a1,10
    80005154:	00048513          	mv	a0,s1
    80005158:	00000097          	auipc	ra,0x0
    8000515c:	718080e7          	jalr	1816(ra) # 80005870 <_Z8printIntiii>
    printString(".\n");
    80005160:	00004517          	auipc	a0,0x4
    80005164:	04050513          	addi	a0,a0,64 # 800091a0 <CONSOLE_STATUS+0x190>
    80005168:	00000097          	auipc	ra,0x0
    8000516c:	558080e7          	jalr	1368(ra) # 800056c0 <_Z11printStringPKc>
    if(threadNum > n) {
    80005170:	0324c463          	blt	s1,s2,80005198 <_Z29producerConsumer_CPP_Sync_APIv+0x11c>
    } else if (threadNum < 1) {
    80005174:	03205c63          	blez	s2,800051ac <_Z29producerConsumer_CPP_Sync_APIv+0x130>
    BufferCPP *buffer = new BufferCPP(n);
    80005178:	03800513          	li	a0,56
    8000517c:	ffffd097          	auipc	ra,0xffffd
    80005180:	fc8080e7          	jalr	-56(ra) # 80002144 <_Znwm>
    80005184:	00050a93          	mv	s5,a0
    80005188:	00048593          	mv	a1,s1
    8000518c:	00001097          	auipc	ra,0x1
    80005190:	804080e7          	jalr	-2044(ra) # 80005990 <_ZN9BufferCPPC1Ei>
    80005194:	0300006f          	j	800051c4 <_Z29producerConsumer_CPP_Sync_APIv+0x148>
        printString("Broj proizvodjaca ne sme biti manji od velicine bafera!\n");
    80005198:	00004517          	auipc	a0,0x4
    8000519c:	01050513          	addi	a0,a0,16 # 800091a8 <CONSOLE_STATUS+0x198>
    800051a0:	00000097          	auipc	ra,0x0
    800051a4:	520080e7          	jalr	1312(ra) # 800056c0 <_Z11printStringPKc>
        return;
    800051a8:	0140006f          	j	800051bc <_Z29producerConsumer_CPP_Sync_APIv+0x140>
        printString("Broj proizvodjaca mora biti veci od nula!\n");
    800051ac:	00004517          	auipc	a0,0x4
    800051b0:	03c50513          	addi	a0,a0,60 # 800091e8 <CONSOLE_STATUS+0x1d8>
    800051b4:	00000097          	auipc	ra,0x0
    800051b8:	50c080e7          	jalr	1292(ra) # 800056c0 <_Z11printStringPKc>
        return;
    800051bc:	000b8113          	mv	sp,s7
    800051c0:	2380006f          	j	800053f8 <_Z29producerConsumer_CPP_Sync_APIv+0x37c>
    waitForAll = new Semaphore(0);
    800051c4:	01000513          	li	a0,16
    800051c8:	ffffd097          	auipc	ra,0xffffd
    800051cc:	f7c080e7          	jalr	-132(ra) # 80002144 <_Znwm>
    800051d0:	00050493          	mv	s1,a0
    800051d4:	00000593          	li	a1,0
    800051d8:	ffffd097          	auipc	ra,0xffffd
    800051dc:	1c4080e7          	jalr	452(ra) # 8000239c <_ZN9SemaphoreC1Ej>
    800051e0:	00007797          	auipc	a5,0x7
    800051e4:	ce97bc23          	sd	s1,-776(a5) # 8000bed8 <_ZL10waitForAll>
    Thread* threads[threadNum];
    800051e8:	00391793          	slli	a5,s2,0x3
    800051ec:	00f78793          	addi	a5,a5,15
    800051f0:	ff07f793          	andi	a5,a5,-16
    800051f4:	40f10133          	sub	sp,sp,a5
    800051f8:	00010993          	mv	s3,sp
    struct thread_data data[threadNum + 1];
    800051fc:	0019071b          	addiw	a4,s2,1
    80005200:	00171793          	slli	a5,a4,0x1
    80005204:	00e787b3          	add	a5,a5,a4
    80005208:	00379793          	slli	a5,a5,0x3
    8000520c:	00f78793          	addi	a5,a5,15
    80005210:	ff07f793          	andi	a5,a5,-16
    80005214:	40f10133          	sub	sp,sp,a5
    80005218:	00010a13          	mv	s4,sp
    data[threadNum].id = threadNum;
    8000521c:	00191c13          	slli	s8,s2,0x1
    80005220:	012c07b3          	add	a5,s8,s2
    80005224:	00379793          	slli	a5,a5,0x3
    80005228:	00fa07b3          	add	a5,s4,a5
    8000522c:	0127a023          	sw	s2,0(a5)
    data[threadNum].buffer = buffer;
    80005230:	0157b423          	sd	s5,8(a5)
    data[threadNum].wait = waitForAll;
    80005234:	0097b823          	sd	s1,16(a5)
    consumerThread = new ConsumerSync(data+threadNum);
    80005238:	02800513          	li	a0,40
    8000523c:	ffffd097          	auipc	ra,0xffffd
    80005240:	f08080e7          	jalr	-248(ra) # 80002144 <_Znwm>
    80005244:	00050b13          	mv	s6,a0
    80005248:	012c0c33          	add	s8,s8,s2
    8000524c:	003c1c13          	slli	s8,s8,0x3
    80005250:	018a0c33          	add	s8,s4,s8
    ConsumerSync(thread_data* _td):Thread(), td(_td) {}
    80005254:	ffffd097          	auipc	ra,0xffffd
    80005258:	028080e7          	jalr	40(ra) # 8000227c <_ZN6ThreadC1Ev>
    8000525c:	00007797          	auipc	a5,0x7
    80005260:	8c478793          	addi	a5,a5,-1852 # 8000bb20 <_ZTV12ConsumerSync+0x10>
    80005264:	00fb3023          	sd	a5,0(s6)
    80005268:	038b3023          	sd	s8,32(s6)
    consumerThread->start();
    8000526c:	000b0513          	mv	a0,s6
    80005270:	ffffd097          	auipc	ra,0xffffd
    80005274:	03c080e7          	jalr	60(ra) # 800022ac <_ZN6Thread5startEv>
    for (int i = 0; i < threadNum; i++) {
    80005278:	00000493          	li	s1,0
    8000527c:	0380006f          	j	800052b4 <_Z29producerConsumer_CPP_Sync_APIv+0x238>
    ProducerSync(thread_data* _td):Thread(), td(_td) {}
    80005280:	00007797          	auipc	a5,0x7
    80005284:	87878793          	addi	a5,a5,-1928 # 8000baf8 <_ZTV12ProducerSync+0x10>
    80005288:	00fcb023          	sd	a5,0(s9)
    8000528c:	038cb023          	sd	s8,32(s9)
            threads[i] = new ProducerSync(data+i);
    80005290:	00349793          	slli	a5,s1,0x3
    80005294:	00f987b3          	add	a5,s3,a5
    80005298:	0197b023          	sd	s9,0(a5)
        threads[i]->start();
    8000529c:	00349793          	slli	a5,s1,0x3
    800052a0:	00f987b3          	add	a5,s3,a5
    800052a4:	0007b503          	ld	a0,0(a5)
    800052a8:	ffffd097          	auipc	ra,0xffffd
    800052ac:	004080e7          	jalr	4(ra) # 800022ac <_ZN6Thread5startEv>
    for (int i = 0; i < threadNum; i++) {
    800052b0:	0014849b          	addiw	s1,s1,1
    800052b4:	0b24d063          	bge	s1,s2,80005354 <_Z29producerConsumer_CPP_Sync_APIv+0x2d8>
        data[i].id = i;
    800052b8:	00149793          	slli	a5,s1,0x1
    800052bc:	009787b3          	add	a5,a5,s1
    800052c0:	00379793          	slli	a5,a5,0x3
    800052c4:	00fa07b3          	add	a5,s4,a5
    800052c8:	0097a023          	sw	s1,0(a5)
        data[i].buffer = buffer;
    800052cc:	0157b423          	sd	s5,8(a5)
        data[i].wait = waitForAll;
    800052d0:	00007717          	auipc	a4,0x7
    800052d4:	c0873703          	ld	a4,-1016(a4) # 8000bed8 <_ZL10waitForAll>
    800052d8:	00e7b823          	sd	a4,16(a5)
        if(i>0) {
    800052dc:	02905863          	blez	s1,8000530c <_Z29producerConsumer_CPP_Sync_APIv+0x290>
            threads[i] = new ProducerSync(data+i);
    800052e0:	02800513          	li	a0,40
    800052e4:	ffffd097          	auipc	ra,0xffffd
    800052e8:	e60080e7          	jalr	-416(ra) # 80002144 <_Znwm>
    800052ec:	00050c93          	mv	s9,a0
    800052f0:	00149c13          	slli	s8,s1,0x1
    800052f4:	009c0c33          	add	s8,s8,s1
    800052f8:	003c1c13          	slli	s8,s8,0x3
    800052fc:	018a0c33          	add	s8,s4,s8
    ProducerSync(thread_data* _td):Thread(), td(_td) {}
    80005300:	ffffd097          	auipc	ra,0xffffd
    80005304:	f7c080e7          	jalr	-132(ra) # 8000227c <_ZN6ThreadC1Ev>
    80005308:	f79ff06f          	j	80005280 <_Z29producerConsumer_CPP_Sync_APIv+0x204>
            threads[i] = new ProducerKeyboard(data+i);
    8000530c:	02800513          	li	a0,40
    80005310:	ffffd097          	auipc	ra,0xffffd
    80005314:	e34080e7          	jalr	-460(ra) # 80002144 <_Znwm>
    80005318:	00050c93          	mv	s9,a0
    8000531c:	00149c13          	slli	s8,s1,0x1
    80005320:	009c0c33          	add	s8,s8,s1
    80005324:	003c1c13          	slli	s8,s8,0x3
    80005328:	018a0c33          	add	s8,s4,s8
    ProducerKeyboard(thread_data* _td):Thread(), td(_td) {}
    8000532c:	ffffd097          	auipc	ra,0xffffd
    80005330:	f50080e7          	jalr	-176(ra) # 8000227c <_ZN6ThreadC1Ev>
    80005334:	00006797          	auipc	a5,0x6
    80005338:	79c78793          	addi	a5,a5,1948 # 8000bad0 <_ZTV16ProducerKeyboard+0x10>
    8000533c:	00fcb023          	sd	a5,0(s9)
    80005340:	038cb023          	sd	s8,32(s9)
            threads[i] = new ProducerKeyboard(data+i);
    80005344:	00349793          	slli	a5,s1,0x3
    80005348:	00f987b3          	add	a5,s3,a5
    8000534c:	0197b023          	sd	s9,0(a5)
    80005350:	f4dff06f          	j	8000529c <_Z29producerConsumer_CPP_Sync_APIv+0x220>
    Thread::dispatch();
    80005354:	ffffd097          	auipc	ra,0xffffd
    80005358:	fa0080e7          	jalr	-96(ra) # 800022f4 <_ZN6Thread8dispatchEv>
    for (int i = 0; i <= threadNum; i++) {
    8000535c:	00000493          	li	s1,0
    80005360:	00994e63          	blt	s2,s1,8000537c <_Z29producerConsumer_CPP_Sync_APIv+0x300>
        waitForAll->wait();
    80005364:	00007517          	auipc	a0,0x7
    80005368:	b7453503          	ld	a0,-1164(a0) # 8000bed8 <_ZL10waitForAll>
    8000536c:	ffffd097          	auipc	ra,0xffffd
    80005370:	06c080e7          	jalr	108(ra) # 800023d8 <_ZN9Semaphore4waitEv>
    for (int i = 0; i <= threadNum; i++) {
    80005374:	0014849b          	addiw	s1,s1,1
    80005378:	fe9ff06f          	j	80005360 <_Z29producerConsumer_CPP_Sync_APIv+0x2e4>
    for (int i = 0; i < threadNum; i++) {
    8000537c:	00000493          	li	s1,0
    80005380:	0080006f          	j	80005388 <_Z29producerConsumer_CPP_Sync_APIv+0x30c>
    80005384:	0014849b          	addiw	s1,s1,1
    80005388:	0324d263          	bge	s1,s2,800053ac <_Z29producerConsumer_CPP_Sync_APIv+0x330>
        delete threads[i];
    8000538c:	00349793          	slli	a5,s1,0x3
    80005390:	00f987b3          	add	a5,s3,a5
    80005394:	0007b503          	ld	a0,0(a5)
    80005398:	fe0506e3          	beqz	a0,80005384 <_Z29producerConsumer_CPP_Sync_APIv+0x308>
    8000539c:	00053783          	ld	a5,0(a0)
    800053a0:	0087b783          	ld	a5,8(a5)
    800053a4:	000780e7          	jalr	a5
    800053a8:	fddff06f          	j	80005384 <_Z29producerConsumer_CPP_Sync_APIv+0x308>
    delete consumerThread;
    800053ac:	000b0a63          	beqz	s6,800053c0 <_Z29producerConsumer_CPP_Sync_APIv+0x344>
    800053b0:	000b3783          	ld	a5,0(s6)
    800053b4:	0087b783          	ld	a5,8(a5)
    800053b8:	000b0513          	mv	a0,s6
    800053bc:	000780e7          	jalr	a5
    delete waitForAll;
    800053c0:	00007517          	auipc	a0,0x7
    800053c4:	b1853503          	ld	a0,-1256(a0) # 8000bed8 <_ZL10waitForAll>
    800053c8:	00050863          	beqz	a0,800053d8 <_Z29producerConsumer_CPP_Sync_APIv+0x35c>
    800053cc:	00053783          	ld	a5,0(a0)
    800053d0:	0087b783          	ld	a5,8(a5)
    800053d4:	000780e7          	jalr	a5
    delete buffer;
    800053d8:	000a8e63          	beqz	s5,800053f4 <_Z29producerConsumer_CPP_Sync_APIv+0x378>
    800053dc:	000a8513          	mv	a0,s5
    800053e0:	00001097          	auipc	ra,0x1
    800053e4:	8a8080e7          	jalr	-1880(ra) # 80005c88 <_ZN9BufferCPPD1Ev>
    800053e8:	000a8513          	mv	a0,s5
    800053ec:	ffffd097          	auipc	ra,0xffffd
    800053f0:	d80080e7          	jalr	-640(ra) # 8000216c <_ZdlPv>
    800053f4:	000b8113          	mv	sp,s7

}
    800053f8:	f8040113          	addi	sp,s0,-128
    800053fc:	07813083          	ld	ra,120(sp)
    80005400:	07013403          	ld	s0,112(sp)
    80005404:	06813483          	ld	s1,104(sp)
    80005408:	06013903          	ld	s2,96(sp)
    8000540c:	05813983          	ld	s3,88(sp)
    80005410:	05013a03          	ld	s4,80(sp)
    80005414:	04813a83          	ld	s5,72(sp)
    80005418:	04013b03          	ld	s6,64(sp)
    8000541c:	03813b83          	ld	s7,56(sp)
    80005420:	03013c03          	ld	s8,48(sp)
    80005424:	02813c83          	ld	s9,40(sp)
    80005428:	08010113          	addi	sp,sp,128
    8000542c:	00008067          	ret
    80005430:	00050493          	mv	s1,a0
    BufferCPP *buffer = new BufferCPP(n);
    80005434:	000a8513          	mv	a0,s5
    80005438:	ffffd097          	auipc	ra,0xffffd
    8000543c:	d34080e7          	jalr	-716(ra) # 8000216c <_ZdlPv>
    80005440:	00048513          	mv	a0,s1
    80005444:	00008097          	auipc	ra,0x8
    80005448:	b74080e7          	jalr	-1164(ra) # 8000cfb8 <_Unwind_Resume>
    8000544c:	00050913          	mv	s2,a0
    waitForAll = new Semaphore(0);
    80005450:	00048513          	mv	a0,s1
    80005454:	ffffd097          	auipc	ra,0xffffd
    80005458:	d18080e7          	jalr	-744(ra) # 8000216c <_ZdlPv>
    8000545c:	00090513          	mv	a0,s2
    80005460:	00008097          	auipc	ra,0x8
    80005464:	b58080e7          	jalr	-1192(ra) # 8000cfb8 <_Unwind_Resume>
    80005468:	00050493          	mv	s1,a0
    consumerThread = new ConsumerSync(data+threadNum);
    8000546c:	000b0513          	mv	a0,s6
    80005470:	ffffd097          	auipc	ra,0xffffd
    80005474:	cfc080e7          	jalr	-772(ra) # 8000216c <_ZdlPv>
    80005478:	00048513          	mv	a0,s1
    8000547c:	00008097          	auipc	ra,0x8
    80005480:	b3c080e7          	jalr	-1220(ra) # 8000cfb8 <_Unwind_Resume>
    80005484:	00050493          	mv	s1,a0
            threads[i] = new ProducerSync(data+i);
    80005488:	000c8513          	mv	a0,s9
    8000548c:	ffffd097          	auipc	ra,0xffffd
    80005490:	ce0080e7          	jalr	-800(ra) # 8000216c <_ZdlPv>
    80005494:	00048513          	mv	a0,s1
    80005498:	00008097          	auipc	ra,0x8
    8000549c:	b20080e7          	jalr	-1248(ra) # 8000cfb8 <_Unwind_Resume>
    800054a0:	00050493          	mv	s1,a0
            threads[i] = new ProducerKeyboard(data+i);
    800054a4:	000c8513          	mv	a0,s9
    800054a8:	ffffd097          	auipc	ra,0xffffd
    800054ac:	cc4080e7          	jalr	-828(ra) # 8000216c <_ZdlPv>
    800054b0:	00048513          	mv	a0,s1
    800054b4:	00008097          	auipc	ra,0x8
    800054b8:	b04080e7          	jalr	-1276(ra) # 8000cfb8 <_Unwind_Resume>

00000000800054bc <_ZN12ConsumerSyncD1Ev>:
class ConsumerSync:public Thread {
    800054bc:	ff010113          	addi	sp,sp,-16
    800054c0:	00113423          	sd	ra,8(sp)
    800054c4:	00813023          	sd	s0,0(sp)
    800054c8:	01010413          	addi	s0,sp,16
    800054cc:	00006797          	auipc	a5,0x6
    800054d0:	65478793          	addi	a5,a5,1620 # 8000bb20 <_ZTV12ConsumerSync+0x10>
    800054d4:	00f53023          	sd	a5,0(a0)
    800054d8:	ffffd097          	auipc	ra,0xffffd
    800054dc:	bd4080e7          	jalr	-1068(ra) # 800020ac <_ZN6ThreadD1Ev>
    800054e0:	00813083          	ld	ra,8(sp)
    800054e4:	00013403          	ld	s0,0(sp)
    800054e8:	01010113          	addi	sp,sp,16
    800054ec:	00008067          	ret

00000000800054f0 <_ZN12ConsumerSyncD0Ev>:
    800054f0:	fe010113          	addi	sp,sp,-32
    800054f4:	00113c23          	sd	ra,24(sp)
    800054f8:	00813823          	sd	s0,16(sp)
    800054fc:	00913423          	sd	s1,8(sp)
    80005500:	02010413          	addi	s0,sp,32
    80005504:	00050493          	mv	s1,a0
    80005508:	00006797          	auipc	a5,0x6
    8000550c:	61878793          	addi	a5,a5,1560 # 8000bb20 <_ZTV12ConsumerSync+0x10>
    80005510:	00f53023          	sd	a5,0(a0)
    80005514:	ffffd097          	auipc	ra,0xffffd
    80005518:	b98080e7          	jalr	-1128(ra) # 800020ac <_ZN6ThreadD1Ev>
    8000551c:	00048513          	mv	a0,s1
    80005520:	ffffd097          	auipc	ra,0xffffd
    80005524:	c4c080e7          	jalr	-948(ra) # 8000216c <_ZdlPv>
    80005528:	01813083          	ld	ra,24(sp)
    8000552c:	01013403          	ld	s0,16(sp)
    80005530:	00813483          	ld	s1,8(sp)
    80005534:	02010113          	addi	sp,sp,32
    80005538:	00008067          	ret

000000008000553c <_ZN12ProducerSyncD1Ev>:
class ProducerSync:public Thread {
    8000553c:	ff010113          	addi	sp,sp,-16
    80005540:	00113423          	sd	ra,8(sp)
    80005544:	00813023          	sd	s0,0(sp)
    80005548:	01010413          	addi	s0,sp,16
    8000554c:	00006797          	auipc	a5,0x6
    80005550:	5ac78793          	addi	a5,a5,1452 # 8000baf8 <_ZTV12ProducerSync+0x10>
    80005554:	00f53023          	sd	a5,0(a0)
    80005558:	ffffd097          	auipc	ra,0xffffd
    8000555c:	b54080e7          	jalr	-1196(ra) # 800020ac <_ZN6ThreadD1Ev>
    80005560:	00813083          	ld	ra,8(sp)
    80005564:	00013403          	ld	s0,0(sp)
    80005568:	01010113          	addi	sp,sp,16
    8000556c:	00008067          	ret

0000000080005570 <_ZN12ProducerSyncD0Ev>:
    80005570:	fe010113          	addi	sp,sp,-32
    80005574:	00113c23          	sd	ra,24(sp)
    80005578:	00813823          	sd	s0,16(sp)
    8000557c:	00913423          	sd	s1,8(sp)
    80005580:	02010413          	addi	s0,sp,32
    80005584:	00050493          	mv	s1,a0
    80005588:	00006797          	auipc	a5,0x6
    8000558c:	57078793          	addi	a5,a5,1392 # 8000baf8 <_ZTV12ProducerSync+0x10>
    80005590:	00f53023          	sd	a5,0(a0)
    80005594:	ffffd097          	auipc	ra,0xffffd
    80005598:	b18080e7          	jalr	-1256(ra) # 800020ac <_ZN6ThreadD1Ev>
    8000559c:	00048513          	mv	a0,s1
    800055a0:	ffffd097          	auipc	ra,0xffffd
    800055a4:	bcc080e7          	jalr	-1076(ra) # 8000216c <_ZdlPv>
    800055a8:	01813083          	ld	ra,24(sp)
    800055ac:	01013403          	ld	s0,16(sp)
    800055b0:	00813483          	ld	s1,8(sp)
    800055b4:	02010113          	addi	sp,sp,32
    800055b8:	00008067          	ret

00000000800055bc <_ZN16ProducerKeyboardD1Ev>:
class ProducerKeyboard:public Thread {
    800055bc:	ff010113          	addi	sp,sp,-16
    800055c0:	00113423          	sd	ra,8(sp)
    800055c4:	00813023          	sd	s0,0(sp)
    800055c8:	01010413          	addi	s0,sp,16
    800055cc:	00006797          	auipc	a5,0x6
    800055d0:	50478793          	addi	a5,a5,1284 # 8000bad0 <_ZTV16ProducerKeyboard+0x10>
    800055d4:	00f53023          	sd	a5,0(a0)
    800055d8:	ffffd097          	auipc	ra,0xffffd
    800055dc:	ad4080e7          	jalr	-1324(ra) # 800020ac <_ZN6ThreadD1Ev>
    800055e0:	00813083          	ld	ra,8(sp)
    800055e4:	00013403          	ld	s0,0(sp)
    800055e8:	01010113          	addi	sp,sp,16
    800055ec:	00008067          	ret

00000000800055f0 <_ZN16ProducerKeyboardD0Ev>:
    800055f0:	fe010113          	addi	sp,sp,-32
    800055f4:	00113c23          	sd	ra,24(sp)
    800055f8:	00813823          	sd	s0,16(sp)
    800055fc:	00913423          	sd	s1,8(sp)
    80005600:	02010413          	addi	s0,sp,32
    80005604:	00050493          	mv	s1,a0
    80005608:	00006797          	auipc	a5,0x6
    8000560c:	4c878793          	addi	a5,a5,1224 # 8000bad0 <_ZTV16ProducerKeyboard+0x10>
    80005610:	00f53023          	sd	a5,0(a0)
    80005614:	ffffd097          	auipc	ra,0xffffd
    80005618:	a98080e7          	jalr	-1384(ra) # 800020ac <_ZN6ThreadD1Ev>
    8000561c:	00048513          	mv	a0,s1
    80005620:	ffffd097          	auipc	ra,0xffffd
    80005624:	b4c080e7          	jalr	-1204(ra) # 8000216c <_ZdlPv>
    80005628:	01813083          	ld	ra,24(sp)
    8000562c:	01013403          	ld	s0,16(sp)
    80005630:	00813483          	ld	s1,8(sp)
    80005634:	02010113          	addi	sp,sp,32
    80005638:	00008067          	ret

000000008000563c <_ZN16ProducerKeyboard3runEv>:
    void run() override {
    8000563c:	ff010113          	addi	sp,sp,-16
    80005640:	00113423          	sd	ra,8(sp)
    80005644:	00813023          	sd	s0,0(sp)
    80005648:	01010413          	addi	s0,sp,16
        producerKeyboard(td);
    8000564c:	02053583          	ld	a1,32(a0)
    80005650:	fffff097          	auipc	ra,0xfffff
    80005654:	7e4080e7          	jalr	2020(ra) # 80004e34 <_ZN16ProducerKeyboard16producerKeyboardEPv>
    }
    80005658:	00813083          	ld	ra,8(sp)
    8000565c:	00013403          	ld	s0,0(sp)
    80005660:	01010113          	addi	sp,sp,16
    80005664:	00008067          	ret

0000000080005668 <_ZN12ProducerSync3runEv>:
    void run() override {
    80005668:	ff010113          	addi	sp,sp,-16
    8000566c:	00113423          	sd	ra,8(sp)
    80005670:	00813023          	sd	s0,0(sp)
    80005674:	01010413          	addi	s0,sp,16
        producer(td);
    80005678:	02053583          	ld	a1,32(a0)
    8000567c:	00000097          	auipc	ra,0x0
    80005680:	878080e7          	jalr	-1928(ra) # 80004ef4 <_ZN12ProducerSync8producerEPv>
    }
    80005684:	00813083          	ld	ra,8(sp)
    80005688:	00013403          	ld	s0,0(sp)
    8000568c:	01010113          	addi	sp,sp,16
    80005690:	00008067          	ret

0000000080005694 <_ZN12ConsumerSync3runEv>:
    void run() override {
    80005694:	ff010113          	addi	sp,sp,-16
    80005698:	00113423          	sd	ra,8(sp)
    8000569c:	00813023          	sd	s0,0(sp)
    800056a0:	01010413          	addi	s0,sp,16
        consumer(td);
    800056a4:	02053583          	ld	a1,32(a0)
    800056a8:	00000097          	auipc	ra,0x0
    800056ac:	8e0080e7          	jalr	-1824(ra) # 80004f88 <_ZN12ConsumerSync8consumerEPv>
    }
    800056b0:	00813083          	ld	ra,8(sp)
    800056b4:	00013403          	ld	s0,0(sp)
    800056b8:	01010113          	addi	sp,sp,16
    800056bc:	00008067          	ret

00000000800056c0 <_Z11printStringPKc>:

#define LOCK() while(copy_and_swap(lockPrint, 0, 1)) thread_dispatch()
#define UNLOCK() while(copy_and_swap(lockPrint, 1, 0))

void printString(char const *string)
{
    800056c0:	fe010113          	addi	sp,sp,-32
    800056c4:	00113c23          	sd	ra,24(sp)
    800056c8:	00813823          	sd	s0,16(sp)
    800056cc:	00913423          	sd	s1,8(sp)
    800056d0:	02010413          	addi	s0,sp,32
    800056d4:	00050493          	mv	s1,a0
    LOCK();
    800056d8:	00100613          	li	a2,1
    800056dc:	00000593          	li	a1,0
    800056e0:	00007517          	auipc	a0,0x7
    800056e4:	80050513          	addi	a0,a0,-2048 # 8000bee0 <lockPrint>
    800056e8:	ffffc097          	auipc	ra,0xffffc
    800056ec:	a90080e7          	jalr	-1392(ra) # 80001178 <copy_and_swap>
    800056f0:	00050863          	beqz	a0,80005700 <_Z11printStringPKc+0x40>
    800056f4:	ffffc097          	auipc	ra,0xffffc
    800056f8:	030080e7          	jalr	48(ra) # 80001724 <_Z15thread_dispatchv>
    800056fc:	fddff06f          	j	800056d8 <_Z11printStringPKc+0x18>
    while (*string != '\0')
    80005700:	0004c503          	lbu	a0,0(s1)
    80005704:	00050a63          	beqz	a0,80005718 <_Z11printStringPKc+0x58>
    {
        putc(*string);
    80005708:	ffffc097          	auipc	ra,0xffffc
    8000570c:	20c080e7          	jalr	524(ra) # 80001914 <_Z4putcc>
        string++;
    80005710:	00148493          	addi	s1,s1,1
    while (*string != '\0')
    80005714:	fedff06f          	j	80005700 <_Z11printStringPKc+0x40>
    }
    UNLOCK();
    80005718:	00000613          	li	a2,0
    8000571c:	00100593          	li	a1,1
    80005720:	00006517          	auipc	a0,0x6
    80005724:	7c050513          	addi	a0,a0,1984 # 8000bee0 <lockPrint>
    80005728:	ffffc097          	auipc	ra,0xffffc
    8000572c:	a50080e7          	jalr	-1456(ra) # 80001178 <copy_and_swap>
    80005730:	fe0514e3          	bnez	a0,80005718 <_Z11printStringPKc+0x58>
}
    80005734:	01813083          	ld	ra,24(sp)
    80005738:	01013403          	ld	s0,16(sp)
    8000573c:	00813483          	ld	s1,8(sp)
    80005740:	02010113          	addi	sp,sp,32
    80005744:	00008067          	ret

0000000080005748 <_Z9getStringPci>:

char* getString(char *buf, int max) {
    80005748:	fd010113          	addi	sp,sp,-48
    8000574c:	02113423          	sd	ra,40(sp)
    80005750:	02813023          	sd	s0,32(sp)
    80005754:	00913c23          	sd	s1,24(sp)
    80005758:	01213823          	sd	s2,16(sp)
    8000575c:	01313423          	sd	s3,8(sp)
    80005760:	01413023          	sd	s4,0(sp)
    80005764:	03010413          	addi	s0,sp,48
    80005768:	00050993          	mv	s3,a0
    8000576c:	00058a13          	mv	s4,a1
    LOCK();
    80005770:	00100613          	li	a2,1
    80005774:	00000593          	li	a1,0
    80005778:	00006517          	auipc	a0,0x6
    8000577c:	76850513          	addi	a0,a0,1896 # 8000bee0 <lockPrint>
    80005780:	ffffc097          	auipc	ra,0xffffc
    80005784:	9f8080e7          	jalr	-1544(ra) # 80001178 <copy_and_swap>
    80005788:	00050863          	beqz	a0,80005798 <_Z9getStringPci+0x50>
    8000578c:	ffffc097          	auipc	ra,0xffffc
    80005790:	f98080e7          	jalr	-104(ra) # 80001724 <_Z15thread_dispatchv>
    80005794:	fddff06f          	j	80005770 <_Z9getStringPci+0x28>
    int i, cc;
    char c;

    for(i=0; i+1 < max; ){
    80005798:	00000913          	li	s2,0
    8000579c:	00090493          	mv	s1,s2
    800057a0:	0019091b          	addiw	s2,s2,1
    800057a4:	03495a63          	bge	s2,s4,800057d8 <_Z9getStringPci+0x90>
        cc = getc();
    800057a8:	ffffc097          	auipc	ra,0xffffc
    800057ac:	190080e7          	jalr	400(ra) # 80001938 <_Z4getcv>
        if(cc < 1)
    800057b0:	02050463          	beqz	a0,800057d8 <_Z9getStringPci+0x90>
            break;
        c = cc;
        buf[i++] = c;
    800057b4:	009984b3          	add	s1,s3,s1
    800057b8:	00a48023          	sb	a0,0(s1)
        if(c == '\n' || c == '\r')
    800057bc:	00a00793          	li	a5,10
    800057c0:	00f50a63          	beq	a0,a5,800057d4 <_Z9getStringPci+0x8c>
    800057c4:	00d00793          	li	a5,13
    800057c8:	fcf51ae3          	bne	a0,a5,8000579c <_Z9getStringPci+0x54>
        buf[i++] = c;
    800057cc:	00090493          	mv	s1,s2
    800057d0:	0080006f          	j	800057d8 <_Z9getStringPci+0x90>
    800057d4:	00090493          	mv	s1,s2
            break;
    }
    buf[i] = '\0';
    800057d8:	009984b3          	add	s1,s3,s1
    800057dc:	00048023          	sb	zero,0(s1)

    UNLOCK();
    800057e0:	00000613          	li	a2,0
    800057e4:	00100593          	li	a1,1
    800057e8:	00006517          	auipc	a0,0x6
    800057ec:	6f850513          	addi	a0,a0,1784 # 8000bee0 <lockPrint>
    800057f0:	ffffc097          	auipc	ra,0xffffc
    800057f4:	988080e7          	jalr	-1656(ra) # 80001178 <copy_and_swap>
    800057f8:	fe0514e3          	bnez	a0,800057e0 <_Z9getStringPci+0x98>
    return buf;
}
    800057fc:	00098513          	mv	a0,s3
    80005800:	02813083          	ld	ra,40(sp)
    80005804:	02013403          	ld	s0,32(sp)
    80005808:	01813483          	ld	s1,24(sp)
    8000580c:	01013903          	ld	s2,16(sp)
    80005810:	00813983          	ld	s3,8(sp)
    80005814:	00013a03          	ld	s4,0(sp)
    80005818:	03010113          	addi	sp,sp,48
    8000581c:	00008067          	ret

0000000080005820 <_Z11stringToIntPKc>:

int stringToInt(const char *s) {
    80005820:	ff010113          	addi	sp,sp,-16
    80005824:	00813423          	sd	s0,8(sp)
    80005828:	01010413          	addi	s0,sp,16
    8000582c:	00050693          	mv	a3,a0
    int n;

    n = 0;
    80005830:	00000513          	li	a0,0
    while ('0' <= *s && *s <= '9')
    80005834:	0006c603          	lbu	a2,0(a3)
    80005838:	fd06071b          	addiw	a4,a2,-48
    8000583c:	0ff77713          	andi	a4,a4,255
    80005840:	00900793          	li	a5,9
    80005844:	02e7e063          	bltu	a5,a4,80005864 <_Z11stringToIntPKc+0x44>
        n = n * 10 + *s++ - '0';
    80005848:	0025179b          	slliw	a5,a0,0x2
    8000584c:	00a787bb          	addw	a5,a5,a0
    80005850:	0017979b          	slliw	a5,a5,0x1
    80005854:	00168693          	addi	a3,a3,1
    80005858:	00c787bb          	addw	a5,a5,a2
    8000585c:	fd07851b          	addiw	a0,a5,-48
    while ('0' <= *s && *s <= '9')
    80005860:	fd5ff06f          	j	80005834 <_Z11stringToIntPKc+0x14>
    return n;
}
    80005864:	00813403          	ld	s0,8(sp)
    80005868:	01010113          	addi	sp,sp,16
    8000586c:	00008067          	ret

0000000080005870 <_Z8printIntiii>:

char digits[] = "0123456789ABCDEF";

void printInt(int xx, int base, int sgn)
{
    80005870:	fc010113          	addi	sp,sp,-64
    80005874:	02113c23          	sd	ra,56(sp)
    80005878:	02813823          	sd	s0,48(sp)
    8000587c:	02913423          	sd	s1,40(sp)
    80005880:	03213023          	sd	s2,32(sp)
    80005884:	01313c23          	sd	s3,24(sp)
    80005888:	04010413          	addi	s0,sp,64
    8000588c:	00050493          	mv	s1,a0
    80005890:	00058913          	mv	s2,a1
    80005894:	00060993          	mv	s3,a2
    LOCK();
    80005898:	00100613          	li	a2,1
    8000589c:	00000593          	li	a1,0
    800058a0:	00006517          	auipc	a0,0x6
    800058a4:	64050513          	addi	a0,a0,1600 # 8000bee0 <lockPrint>
    800058a8:	ffffc097          	auipc	ra,0xffffc
    800058ac:	8d0080e7          	jalr	-1840(ra) # 80001178 <copy_and_swap>
    800058b0:	00050863          	beqz	a0,800058c0 <_Z8printIntiii+0x50>
    800058b4:	ffffc097          	auipc	ra,0xffffc
    800058b8:	e70080e7          	jalr	-400(ra) # 80001724 <_Z15thread_dispatchv>
    800058bc:	fddff06f          	j	80005898 <_Z8printIntiii+0x28>
    char buf[16];
    int i, neg;
    uint x;

    neg = 0;
    if(sgn && xx < 0){
    800058c0:	00098463          	beqz	s3,800058c8 <_Z8printIntiii+0x58>
    800058c4:	0804c463          	bltz	s1,8000594c <_Z8printIntiii+0xdc>
        neg = 1;
        x = -xx;
    } else {
        x = xx;
    800058c8:	0004851b          	sext.w	a0,s1
    neg = 0;
    800058cc:	00000593          	li	a1,0
    }

    i = 0;
    800058d0:	00000493          	li	s1,0
    do{
        buf[i++] = digits[x % base];
    800058d4:	0009079b          	sext.w	a5,s2
    800058d8:	0325773b          	remuw	a4,a0,s2
    800058dc:	00048613          	mv	a2,s1
    800058e0:	0014849b          	addiw	s1,s1,1
    800058e4:	02071693          	slli	a3,a4,0x20
    800058e8:	0206d693          	srli	a3,a3,0x20
    800058ec:	00006717          	auipc	a4,0x6
    800058f0:	24c70713          	addi	a4,a4,588 # 8000bb38 <digits>
    800058f4:	00d70733          	add	a4,a4,a3
    800058f8:	00074683          	lbu	a3,0(a4)
    800058fc:	fd040713          	addi	a4,s0,-48
    80005900:	00c70733          	add	a4,a4,a2
    80005904:	fed70823          	sb	a3,-16(a4)
    }while((x /= base) != 0);
    80005908:	0005071b          	sext.w	a4,a0
    8000590c:	0325553b          	divuw	a0,a0,s2
    80005910:	fcf772e3          	bgeu	a4,a5,800058d4 <_Z8printIntiii+0x64>
    if(neg)
    80005914:	00058c63          	beqz	a1,8000592c <_Z8printIntiii+0xbc>
        buf[i++] = '-';
    80005918:	fd040793          	addi	a5,s0,-48
    8000591c:	009784b3          	add	s1,a5,s1
    80005920:	02d00793          	li	a5,45
    80005924:	fef48823          	sb	a5,-16(s1)
    80005928:	0026049b          	addiw	s1,a2,2

    while(--i >= 0)
    8000592c:	fff4849b          	addiw	s1,s1,-1
    80005930:	0204c463          	bltz	s1,80005958 <_Z8printIntiii+0xe8>
        putc(buf[i]);
    80005934:	fd040793          	addi	a5,s0,-48
    80005938:	009787b3          	add	a5,a5,s1
    8000593c:	ff07c503          	lbu	a0,-16(a5)
    80005940:	ffffc097          	auipc	ra,0xffffc
    80005944:	fd4080e7          	jalr	-44(ra) # 80001914 <_Z4putcc>
    80005948:	fe5ff06f          	j	8000592c <_Z8printIntiii+0xbc>
        x = -xx;
    8000594c:	4090053b          	negw	a0,s1
        neg = 1;
    80005950:	00100593          	li	a1,1
        x = -xx;
    80005954:	f7dff06f          	j	800058d0 <_Z8printIntiii+0x60>

    UNLOCK();
    80005958:	00000613          	li	a2,0
    8000595c:	00100593          	li	a1,1
    80005960:	00006517          	auipc	a0,0x6
    80005964:	58050513          	addi	a0,a0,1408 # 8000bee0 <lockPrint>
    80005968:	ffffc097          	auipc	ra,0xffffc
    8000596c:	810080e7          	jalr	-2032(ra) # 80001178 <copy_and_swap>
    80005970:	fe0514e3          	bnez	a0,80005958 <_Z8printIntiii+0xe8>
    80005974:	03813083          	ld	ra,56(sp)
    80005978:	03013403          	ld	s0,48(sp)
    8000597c:	02813483          	ld	s1,40(sp)
    80005980:	02013903          	ld	s2,32(sp)
    80005984:	01813983          	ld	s3,24(sp)
    80005988:	04010113          	addi	sp,sp,64
    8000598c:	00008067          	ret

0000000080005990 <_ZN9BufferCPPC1Ei>:
#include "buffer_CPP_API.hpp"

BufferCPP::BufferCPP(int _cap) : cap(_cap + 1), head(0), tail(0) {
    80005990:	fd010113          	addi	sp,sp,-48
    80005994:	02113423          	sd	ra,40(sp)
    80005998:	02813023          	sd	s0,32(sp)
    8000599c:	00913c23          	sd	s1,24(sp)
    800059a0:	01213823          	sd	s2,16(sp)
    800059a4:	01313423          	sd	s3,8(sp)
    800059a8:	03010413          	addi	s0,sp,48
    800059ac:	00050493          	mv	s1,a0
    800059b0:	00058913          	mv	s2,a1
    800059b4:	0015879b          	addiw	a5,a1,1
    800059b8:	0007851b          	sext.w	a0,a5
    800059bc:	00f4a023          	sw	a5,0(s1)
    800059c0:	0004a823          	sw	zero,16(s1)
    800059c4:	0004aa23          	sw	zero,20(s1)
    buffer = (int *)mem_alloc(sizeof(int) * cap);
    800059c8:	00251513          	slli	a0,a0,0x2
    800059cc:	ffffc097          	auipc	ra,0xffffc
    800059d0:	c38080e7          	jalr	-968(ra) # 80001604 <_Z9mem_allocm>
    800059d4:	00a4b423          	sd	a0,8(s1)
    itemAvailable = new Semaphore(0);
    800059d8:	01000513          	li	a0,16
    800059dc:	ffffc097          	auipc	ra,0xffffc
    800059e0:	768080e7          	jalr	1896(ra) # 80002144 <_Znwm>
    800059e4:	00050993          	mv	s3,a0
    800059e8:	00000593          	li	a1,0
    800059ec:	ffffd097          	auipc	ra,0xffffd
    800059f0:	9b0080e7          	jalr	-1616(ra) # 8000239c <_ZN9SemaphoreC1Ej>
    800059f4:	0334b023          	sd	s3,32(s1)
    spaceAvailable = new Semaphore(_cap);
    800059f8:	01000513          	li	a0,16
    800059fc:	ffffc097          	auipc	ra,0xffffc
    80005a00:	748080e7          	jalr	1864(ra) # 80002144 <_Znwm>
    80005a04:	00050993          	mv	s3,a0
    80005a08:	00090593          	mv	a1,s2
    80005a0c:	ffffd097          	auipc	ra,0xffffd
    80005a10:	990080e7          	jalr	-1648(ra) # 8000239c <_ZN9SemaphoreC1Ej>
    80005a14:	0134bc23          	sd	s3,24(s1)
    mutexHead = new Semaphore(1);
    80005a18:	01000513          	li	a0,16
    80005a1c:	ffffc097          	auipc	ra,0xffffc
    80005a20:	728080e7          	jalr	1832(ra) # 80002144 <_Znwm>
    80005a24:	00050913          	mv	s2,a0
    80005a28:	00100593          	li	a1,1
    80005a2c:	ffffd097          	auipc	ra,0xffffd
    80005a30:	970080e7          	jalr	-1680(ra) # 8000239c <_ZN9SemaphoreC1Ej>
    80005a34:	0324b423          	sd	s2,40(s1)
    mutexTail = new Semaphore(1);
    80005a38:	01000513          	li	a0,16
    80005a3c:	ffffc097          	auipc	ra,0xffffc
    80005a40:	708080e7          	jalr	1800(ra) # 80002144 <_Znwm>
    80005a44:	00050913          	mv	s2,a0
    80005a48:	00100593          	li	a1,1
    80005a4c:	ffffd097          	auipc	ra,0xffffd
    80005a50:	950080e7          	jalr	-1712(ra) # 8000239c <_ZN9SemaphoreC1Ej>
    80005a54:	0324b823          	sd	s2,48(s1)
}
    80005a58:	02813083          	ld	ra,40(sp)
    80005a5c:	02013403          	ld	s0,32(sp)
    80005a60:	01813483          	ld	s1,24(sp)
    80005a64:	01013903          	ld	s2,16(sp)
    80005a68:	00813983          	ld	s3,8(sp)
    80005a6c:	03010113          	addi	sp,sp,48
    80005a70:	00008067          	ret
    80005a74:	00050493          	mv	s1,a0
    itemAvailable = new Semaphore(0);
    80005a78:	00098513          	mv	a0,s3
    80005a7c:	ffffc097          	auipc	ra,0xffffc
    80005a80:	6f0080e7          	jalr	1776(ra) # 8000216c <_ZdlPv>
    80005a84:	00048513          	mv	a0,s1
    80005a88:	00007097          	auipc	ra,0x7
    80005a8c:	530080e7          	jalr	1328(ra) # 8000cfb8 <_Unwind_Resume>
    80005a90:	00050493          	mv	s1,a0
    spaceAvailable = new Semaphore(_cap);
    80005a94:	00098513          	mv	a0,s3
    80005a98:	ffffc097          	auipc	ra,0xffffc
    80005a9c:	6d4080e7          	jalr	1748(ra) # 8000216c <_ZdlPv>
    80005aa0:	00048513          	mv	a0,s1
    80005aa4:	00007097          	auipc	ra,0x7
    80005aa8:	514080e7          	jalr	1300(ra) # 8000cfb8 <_Unwind_Resume>
    80005aac:	00050493          	mv	s1,a0
    mutexHead = new Semaphore(1);
    80005ab0:	00090513          	mv	a0,s2
    80005ab4:	ffffc097          	auipc	ra,0xffffc
    80005ab8:	6b8080e7          	jalr	1720(ra) # 8000216c <_ZdlPv>
    80005abc:	00048513          	mv	a0,s1
    80005ac0:	00007097          	auipc	ra,0x7
    80005ac4:	4f8080e7          	jalr	1272(ra) # 8000cfb8 <_Unwind_Resume>
    80005ac8:	00050493          	mv	s1,a0
    mutexTail = new Semaphore(1);
    80005acc:	00090513          	mv	a0,s2
    80005ad0:	ffffc097          	auipc	ra,0xffffc
    80005ad4:	69c080e7          	jalr	1692(ra) # 8000216c <_ZdlPv>
    80005ad8:	00048513          	mv	a0,s1
    80005adc:	00007097          	auipc	ra,0x7
    80005ae0:	4dc080e7          	jalr	1244(ra) # 8000cfb8 <_Unwind_Resume>

0000000080005ae4 <_ZN9BufferCPP3putEi>:
    delete mutexTail;
    delete mutexHead;

}

void BufferCPP::put(int val) {
    80005ae4:	fe010113          	addi	sp,sp,-32
    80005ae8:	00113c23          	sd	ra,24(sp)
    80005aec:	00813823          	sd	s0,16(sp)
    80005af0:	00913423          	sd	s1,8(sp)
    80005af4:	01213023          	sd	s2,0(sp)
    80005af8:	02010413          	addi	s0,sp,32
    80005afc:	00050493          	mv	s1,a0
    80005b00:	00058913          	mv	s2,a1
    spaceAvailable->wait();
    80005b04:	01853503          	ld	a0,24(a0)
    80005b08:	ffffd097          	auipc	ra,0xffffd
    80005b0c:	8d0080e7          	jalr	-1840(ra) # 800023d8 <_ZN9Semaphore4waitEv>

    mutexTail->wait();
    80005b10:	0304b503          	ld	a0,48(s1)
    80005b14:	ffffd097          	auipc	ra,0xffffd
    80005b18:	8c4080e7          	jalr	-1852(ra) # 800023d8 <_ZN9Semaphore4waitEv>
    buffer[tail] = val;
    80005b1c:	0084b783          	ld	a5,8(s1)
    80005b20:	0144a703          	lw	a4,20(s1)
    80005b24:	00271713          	slli	a4,a4,0x2
    80005b28:	00e787b3          	add	a5,a5,a4
    80005b2c:	0127a023          	sw	s2,0(a5)
    tail = (tail + 1) % cap;
    80005b30:	0144a783          	lw	a5,20(s1)
    80005b34:	0017879b          	addiw	a5,a5,1
    80005b38:	0004a703          	lw	a4,0(s1)
    80005b3c:	02e7e7bb          	remw	a5,a5,a4
    80005b40:	00f4aa23          	sw	a5,20(s1)
    mutexTail->signal();
    80005b44:	0304b503          	ld	a0,48(s1)
    80005b48:	ffffd097          	auipc	ra,0xffffd
    80005b4c:	8bc080e7          	jalr	-1860(ra) # 80002404 <_ZN9Semaphore6signalEv>

    itemAvailable->signal();
    80005b50:	0204b503          	ld	a0,32(s1)
    80005b54:	ffffd097          	auipc	ra,0xffffd
    80005b58:	8b0080e7          	jalr	-1872(ra) # 80002404 <_ZN9Semaphore6signalEv>

}
    80005b5c:	01813083          	ld	ra,24(sp)
    80005b60:	01013403          	ld	s0,16(sp)
    80005b64:	00813483          	ld	s1,8(sp)
    80005b68:	00013903          	ld	s2,0(sp)
    80005b6c:	02010113          	addi	sp,sp,32
    80005b70:	00008067          	ret

0000000080005b74 <_ZN9BufferCPP3getEv>:

int BufferCPP::get() {
    80005b74:	fe010113          	addi	sp,sp,-32
    80005b78:	00113c23          	sd	ra,24(sp)
    80005b7c:	00813823          	sd	s0,16(sp)
    80005b80:	00913423          	sd	s1,8(sp)
    80005b84:	01213023          	sd	s2,0(sp)
    80005b88:	02010413          	addi	s0,sp,32
    80005b8c:	00050493          	mv	s1,a0
    itemAvailable->wait();
    80005b90:	02053503          	ld	a0,32(a0)
    80005b94:	ffffd097          	auipc	ra,0xffffd
    80005b98:	844080e7          	jalr	-1980(ra) # 800023d8 <_ZN9Semaphore4waitEv>

    mutexHead->wait();
    80005b9c:	0284b503          	ld	a0,40(s1)
    80005ba0:	ffffd097          	auipc	ra,0xffffd
    80005ba4:	838080e7          	jalr	-1992(ra) # 800023d8 <_ZN9Semaphore4waitEv>

    int ret = buffer[head];
    80005ba8:	0084b703          	ld	a4,8(s1)
    80005bac:	0104a783          	lw	a5,16(s1)
    80005bb0:	00279693          	slli	a3,a5,0x2
    80005bb4:	00d70733          	add	a4,a4,a3
    80005bb8:	00072903          	lw	s2,0(a4)
    head = (head + 1) % cap;
    80005bbc:	0017879b          	addiw	a5,a5,1
    80005bc0:	0004a703          	lw	a4,0(s1)
    80005bc4:	02e7e7bb          	remw	a5,a5,a4
    80005bc8:	00f4a823          	sw	a5,16(s1)
    mutexHead->signal();
    80005bcc:	0284b503          	ld	a0,40(s1)
    80005bd0:	ffffd097          	auipc	ra,0xffffd
    80005bd4:	834080e7          	jalr	-1996(ra) # 80002404 <_ZN9Semaphore6signalEv>

    spaceAvailable->signal();
    80005bd8:	0184b503          	ld	a0,24(s1)
    80005bdc:	ffffd097          	auipc	ra,0xffffd
    80005be0:	828080e7          	jalr	-2008(ra) # 80002404 <_ZN9Semaphore6signalEv>

    return ret;
}
    80005be4:	00090513          	mv	a0,s2
    80005be8:	01813083          	ld	ra,24(sp)
    80005bec:	01013403          	ld	s0,16(sp)
    80005bf0:	00813483          	ld	s1,8(sp)
    80005bf4:	00013903          	ld	s2,0(sp)
    80005bf8:	02010113          	addi	sp,sp,32
    80005bfc:	00008067          	ret

0000000080005c00 <_ZN9BufferCPP6getCntEv>:

int BufferCPP::getCnt() {
    80005c00:	fe010113          	addi	sp,sp,-32
    80005c04:	00113c23          	sd	ra,24(sp)
    80005c08:	00813823          	sd	s0,16(sp)
    80005c0c:	00913423          	sd	s1,8(sp)
    80005c10:	01213023          	sd	s2,0(sp)
    80005c14:	02010413          	addi	s0,sp,32
    80005c18:	00050493          	mv	s1,a0
    int ret;

    mutexHead->wait();
    80005c1c:	02853503          	ld	a0,40(a0)
    80005c20:	ffffc097          	auipc	ra,0xffffc
    80005c24:	7b8080e7          	jalr	1976(ra) # 800023d8 <_ZN9Semaphore4waitEv>
    mutexTail->wait();
    80005c28:	0304b503          	ld	a0,48(s1)
    80005c2c:	ffffc097          	auipc	ra,0xffffc
    80005c30:	7ac080e7          	jalr	1964(ra) # 800023d8 <_ZN9Semaphore4waitEv>

    if (tail >= head) {
    80005c34:	0144a783          	lw	a5,20(s1)
    80005c38:	0104a903          	lw	s2,16(s1)
    80005c3c:	0327ce63          	blt	a5,s2,80005c78 <_ZN9BufferCPP6getCntEv+0x78>
        ret = tail - head;
    80005c40:	4127893b          	subw	s2,a5,s2
    } else {
        ret = cap - head + tail;
    }

    mutexTail->signal();
    80005c44:	0304b503          	ld	a0,48(s1)
    80005c48:	ffffc097          	auipc	ra,0xffffc
    80005c4c:	7bc080e7          	jalr	1980(ra) # 80002404 <_ZN9Semaphore6signalEv>
    mutexHead->signal();
    80005c50:	0284b503          	ld	a0,40(s1)
    80005c54:	ffffc097          	auipc	ra,0xffffc
    80005c58:	7b0080e7          	jalr	1968(ra) # 80002404 <_ZN9Semaphore6signalEv>

    return ret;
}
    80005c5c:	00090513          	mv	a0,s2
    80005c60:	01813083          	ld	ra,24(sp)
    80005c64:	01013403          	ld	s0,16(sp)
    80005c68:	00813483          	ld	s1,8(sp)
    80005c6c:	00013903          	ld	s2,0(sp)
    80005c70:	02010113          	addi	sp,sp,32
    80005c74:	00008067          	ret
        ret = cap - head + tail;
    80005c78:	0004a703          	lw	a4,0(s1)
    80005c7c:	4127093b          	subw	s2,a4,s2
    80005c80:	00f9093b          	addw	s2,s2,a5
    80005c84:	fc1ff06f          	j	80005c44 <_ZN9BufferCPP6getCntEv+0x44>

0000000080005c88 <_ZN9BufferCPPD1Ev>:
BufferCPP::~BufferCPP() {
    80005c88:	fe010113          	addi	sp,sp,-32
    80005c8c:	00113c23          	sd	ra,24(sp)
    80005c90:	00813823          	sd	s0,16(sp)
    80005c94:	00913423          	sd	s1,8(sp)
    80005c98:	02010413          	addi	s0,sp,32
    80005c9c:	00050493          	mv	s1,a0
    Console::putc('\n');
    80005ca0:	00a00513          	li	a0,10
    80005ca4:	ffffc097          	auipc	ra,0xffffc
    80005ca8:	580080e7          	jalr	1408(ra) # 80002224 <_ZN7Console4putcEc>
    printString("Buffer deleted!\n");
    80005cac:	00003517          	auipc	a0,0x3
    80005cb0:	66450513          	addi	a0,a0,1636 # 80009310 <CONSOLE_STATUS+0x300>
    80005cb4:	00000097          	auipc	ra,0x0
    80005cb8:	a0c080e7          	jalr	-1524(ra) # 800056c0 <_Z11printStringPKc>
    while (getCnt()) {
    80005cbc:	00048513          	mv	a0,s1
    80005cc0:	00000097          	auipc	ra,0x0
    80005cc4:	f40080e7          	jalr	-192(ra) # 80005c00 <_ZN9BufferCPP6getCntEv>
    80005cc8:	02050c63          	beqz	a0,80005d00 <_ZN9BufferCPPD1Ev+0x78>
        char ch = buffer[head];
    80005ccc:	0084b783          	ld	a5,8(s1)
    80005cd0:	0104a703          	lw	a4,16(s1)
    80005cd4:	00271713          	slli	a4,a4,0x2
    80005cd8:	00e787b3          	add	a5,a5,a4
        Console::putc(ch);
    80005cdc:	0007c503          	lbu	a0,0(a5)
    80005ce0:	ffffc097          	auipc	ra,0xffffc
    80005ce4:	544080e7          	jalr	1348(ra) # 80002224 <_ZN7Console4putcEc>
        head = (head + 1) % cap;
    80005ce8:	0104a783          	lw	a5,16(s1)
    80005cec:	0017879b          	addiw	a5,a5,1
    80005cf0:	0004a703          	lw	a4,0(s1)
    80005cf4:	02e7e7bb          	remw	a5,a5,a4
    80005cf8:	00f4a823          	sw	a5,16(s1)
    while (getCnt()) {
    80005cfc:	fc1ff06f          	j	80005cbc <_ZN9BufferCPPD1Ev+0x34>
    Console::putc('!');
    80005d00:	02100513          	li	a0,33
    80005d04:	ffffc097          	auipc	ra,0xffffc
    80005d08:	520080e7          	jalr	1312(ra) # 80002224 <_ZN7Console4putcEc>
    Console::putc('\n');
    80005d0c:	00a00513          	li	a0,10
    80005d10:	ffffc097          	auipc	ra,0xffffc
    80005d14:	514080e7          	jalr	1300(ra) # 80002224 <_ZN7Console4putcEc>
    mem_free(buffer);
    80005d18:	0084b503          	ld	a0,8(s1)
    80005d1c:	ffffc097          	auipc	ra,0xffffc
    80005d20:	91c080e7          	jalr	-1764(ra) # 80001638 <_Z8mem_freePv>
    delete itemAvailable;
    80005d24:	0204b503          	ld	a0,32(s1)
    80005d28:	00050863          	beqz	a0,80005d38 <_ZN9BufferCPPD1Ev+0xb0>
    80005d2c:	00053783          	ld	a5,0(a0)
    80005d30:	0087b783          	ld	a5,8(a5)
    80005d34:	000780e7          	jalr	a5
    delete spaceAvailable;
    80005d38:	0184b503          	ld	a0,24(s1)
    80005d3c:	00050863          	beqz	a0,80005d4c <_ZN9BufferCPPD1Ev+0xc4>
    80005d40:	00053783          	ld	a5,0(a0)
    80005d44:	0087b783          	ld	a5,8(a5)
    80005d48:	000780e7          	jalr	a5
    delete mutexTail;
    80005d4c:	0304b503          	ld	a0,48(s1)
    80005d50:	00050863          	beqz	a0,80005d60 <_ZN9BufferCPPD1Ev+0xd8>
    80005d54:	00053783          	ld	a5,0(a0)
    80005d58:	0087b783          	ld	a5,8(a5)
    80005d5c:	000780e7          	jalr	a5
    delete mutexHead;
    80005d60:	0284b503          	ld	a0,40(s1)
    80005d64:	00050863          	beqz	a0,80005d74 <_ZN9BufferCPPD1Ev+0xec>
    80005d68:	00053783          	ld	a5,0(a0)
    80005d6c:	0087b783          	ld	a5,8(a5)
    80005d70:	000780e7          	jalr	a5
}
    80005d74:	01813083          	ld	ra,24(sp)
    80005d78:	01013403          	ld	s0,16(sp)
    80005d7c:	00813483          	ld	s1,8(sp)
    80005d80:	02010113          	addi	sp,sp,32
    80005d84:	00008067          	ret

0000000080005d88 <_Z8userMainv>:
#include "../test/ConsumerProducer_CPP_API_test.hpp"
#include "System_Mode_test.hpp"

#endif

void userMain() {
    80005d88:	fe010113          	addi	sp,sp,-32
    80005d8c:	00113c23          	sd	ra,24(sp)
    80005d90:	00813823          	sd	s0,16(sp)
    80005d94:	00913423          	sd	s1,8(sp)
    80005d98:	02010413          	addi	s0,sp,32
    printString("Unesite broj testa? [1-7]\n");
    80005d9c:	00003517          	auipc	a0,0x3
    80005da0:	58c50513          	addi	a0,a0,1420 # 80009328 <CONSOLE_STATUS+0x318>
    80005da4:	00000097          	auipc	ra,0x0
    80005da8:	91c080e7          	jalr	-1764(ra) # 800056c0 <_Z11printStringPKc>
    int test = getc() - '0';
    80005dac:	ffffc097          	auipc	ra,0xffffc
    80005db0:	b8c080e7          	jalr	-1140(ra) # 80001938 <_Z4getcv>
    80005db4:	fd05049b          	addiw	s1,a0,-48
    getc(); // Enter posle broja
    80005db8:	ffffc097          	auipc	ra,0xffffc
    80005dbc:	b80080e7          	jalr	-1152(ra) # 80001938 <_Z4getcv>
            printString("Nije navedeno da je zadatak 4 implementiran\n");
            return;
        }
    }

    switch (test) {
    80005dc0:	00700793          	li	a5,7
    80005dc4:	1097e263          	bltu	a5,s1,80005ec8 <_Z8userMainv+0x140>
    80005dc8:	00249493          	slli	s1,s1,0x2
    80005dcc:	00003717          	auipc	a4,0x3
    80005dd0:	7b470713          	addi	a4,a4,1972 # 80009580 <CONSOLE_STATUS+0x570>
    80005dd4:	00e484b3          	add	s1,s1,a4
    80005dd8:	0004a783          	lw	a5,0(s1)
    80005ddc:	00e787b3          	add	a5,a5,a4
    80005de0:	00078067          	jr	a5
        case 1:
#if LEVEL_2_IMPLEMENTED == 1
            Threads_C_API_test();
    80005de4:	fffff097          	auipc	ra,0xfffff
    80005de8:	f54080e7          	jalr	-172(ra) # 80004d38 <_Z18Threads_C_API_testv>
            printString("TEST 1 (zadatak 2, niti C API i sinhrona promena konteksta)\n");
    80005dec:	00003517          	auipc	a0,0x3
    80005df0:	55c50513          	addi	a0,a0,1372 # 80009348 <CONSOLE_STATUS+0x338>
    80005df4:	00000097          	auipc	ra,0x0
    80005df8:	8cc080e7          	jalr	-1844(ra) # 800056c0 <_Z11printStringPKc>
#endif
            break;
        default:
            printString("Niste uneli odgovarajuci broj za test\n");
    }
    80005dfc:	01813083          	ld	ra,24(sp)
    80005e00:	01013403          	ld	s0,16(sp)
    80005e04:	00813483          	ld	s1,8(sp)
    80005e08:	02010113          	addi	sp,sp,32
    80005e0c:	00008067          	ret
            Threads_CPP_API_test();
    80005e10:	ffffe097          	auipc	ra,0xffffe
    80005e14:	e08080e7          	jalr	-504(ra) # 80003c18 <_Z20Threads_CPP_API_testv>
            printString("TEST 2 (zadatak 2., niti CPP API i sinhrona promena konteksta)\n");
    80005e18:	00003517          	auipc	a0,0x3
    80005e1c:	57050513          	addi	a0,a0,1392 # 80009388 <CONSOLE_STATUS+0x378>
    80005e20:	00000097          	auipc	ra,0x0
    80005e24:	8a0080e7          	jalr	-1888(ra) # 800056c0 <_Z11printStringPKc>
            break;
    80005e28:	fd5ff06f          	j	80005dfc <_Z8userMainv+0x74>
            producerConsumer_C_API();
    80005e2c:	ffffd097          	auipc	ra,0xffffd
    80005e30:	640080e7          	jalr	1600(ra) # 8000346c <_Z22producerConsumer_C_APIv>
            printString("TEST 3 (zadatak 3., kompletan C API sa semaforima, sinhrona promena konteksta)\n");
    80005e34:	00003517          	auipc	a0,0x3
    80005e38:	59450513          	addi	a0,a0,1428 # 800093c8 <CONSOLE_STATUS+0x3b8>
    80005e3c:	00000097          	auipc	ra,0x0
    80005e40:	884080e7          	jalr	-1916(ra) # 800056c0 <_Z11printStringPKc>
            break;
    80005e44:	fb9ff06f          	j	80005dfc <_Z8userMainv+0x74>
            producerConsumer_CPP_Sync_API();
    80005e48:	fffff097          	auipc	ra,0xfffff
    80005e4c:	234080e7          	jalr	564(ra) # 8000507c <_Z29producerConsumer_CPP_Sync_APIv>
            printString("TEST 4 (zadatak 3., kompletan CPP API sa semaforima, sinhrona promena konteksta)\n");
    80005e50:	00003517          	auipc	a0,0x3
    80005e54:	5c850513          	addi	a0,a0,1480 # 80009418 <CONSOLE_STATUS+0x408>
    80005e58:	00000097          	auipc	ra,0x0
    80005e5c:	868080e7          	jalr	-1944(ra) # 800056c0 <_Z11printStringPKc>
            break;
    80005e60:	f9dff06f          	j	80005dfc <_Z8userMainv+0x74>
            testSleeping();
    80005e64:	00000097          	auipc	ra,0x0
    80005e68:	11c080e7          	jalr	284(ra) # 80005f80 <_Z12testSleepingv>
            printString("TEST 5 (zadatak 4., thread_sleep test C API)\n");
    80005e6c:	00003517          	auipc	a0,0x3
    80005e70:	60450513          	addi	a0,a0,1540 # 80009470 <CONSOLE_STATUS+0x460>
    80005e74:	00000097          	auipc	ra,0x0
    80005e78:	84c080e7          	jalr	-1972(ra) # 800056c0 <_Z11printStringPKc>
            break;
    80005e7c:	f81ff06f          	j	80005dfc <_Z8userMainv+0x74>
            testConsumerProducer();
    80005e80:	ffffe097          	auipc	ra,0xffffe
    80005e84:	258080e7          	jalr	600(ra) # 800040d8 <_Z20testConsumerProducerv>
            printString("TEST 6 (zadatak 4. CPP API i asinhrona promena konteksta)\n");
    80005e88:	00003517          	auipc	a0,0x3
    80005e8c:	61850513          	addi	a0,a0,1560 # 800094a0 <CONSOLE_STATUS+0x490>
    80005e90:	00000097          	auipc	ra,0x0
    80005e94:	830080e7          	jalr	-2000(ra) # 800056c0 <_Z11printStringPKc>
            break;
    80005e98:	f65ff06f          	j	80005dfc <_Z8userMainv+0x74>
            System_Mode_test();
    80005e9c:	00000097          	auipc	ra,0x0
    80005ea0:	658080e7          	jalr	1624(ra) # 800064f4 <_Z16System_Mode_testv>
            printString("Test se nije uspesno zavrsio\n");
    80005ea4:	00003517          	auipc	a0,0x3
    80005ea8:	63c50513          	addi	a0,a0,1596 # 800094e0 <CONSOLE_STATUS+0x4d0>
    80005eac:	00000097          	auipc	ra,0x0
    80005eb0:	814080e7          	jalr	-2028(ra) # 800056c0 <_Z11printStringPKc>
            printString("TEST 7 (zadatak 2., testiranje da li se korisnicki kod izvrsava u korisnickom rezimu)\n");
    80005eb4:	00003517          	auipc	a0,0x3
    80005eb8:	64c50513          	addi	a0,a0,1612 # 80009500 <CONSOLE_STATUS+0x4f0>
    80005ebc:	00000097          	auipc	ra,0x0
    80005ec0:	804080e7          	jalr	-2044(ra) # 800056c0 <_Z11printStringPKc>
            break;
    80005ec4:	f39ff06f          	j	80005dfc <_Z8userMainv+0x74>
            printString("Niste uneli odgovarajuci broj za test\n");
    80005ec8:	00003517          	auipc	a0,0x3
    80005ecc:	69050513          	addi	a0,a0,1680 # 80009558 <CONSOLE_STATUS+0x548>
    80005ed0:	fffff097          	auipc	ra,0xfffff
    80005ed4:	7f0080e7          	jalr	2032(ra) # 800056c0 <_Z11printStringPKc>
    80005ed8:	f25ff06f          	j	80005dfc <_Z8userMainv+0x74>

0000000080005edc <_ZL9sleepyRunPv>:

#include "printing.hpp"

static volatile bool finished[2];

static void sleepyRun(void *arg) {
    80005edc:	fe010113          	addi	sp,sp,-32
    80005ee0:	00113c23          	sd	ra,24(sp)
    80005ee4:	00813823          	sd	s0,16(sp)
    80005ee8:	00913423          	sd	s1,8(sp)
    80005eec:	01213023          	sd	s2,0(sp)
    80005ef0:	02010413          	addi	s0,sp,32
    time_t sleep_time = *((time_t *) arg);
    80005ef4:	00053903          	ld	s2,0(a0)
    int i = 6;
    80005ef8:	00600493          	li	s1,6
    while (--i > 0) {
    80005efc:	fff4849b          	addiw	s1,s1,-1
    80005f00:	04905463          	blez	s1,80005f48 <_ZL9sleepyRunPv+0x6c>

        printString("Hello ");
    80005f04:	00003517          	auipc	a0,0x3
    80005f08:	69c50513          	addi	a0,a0,1692 # 800095a0 <CONSOLE_STATUS+0x590>
    80005f0c:	fffff097          	auipc	ra,0xfffff
    80005f10:	7b4080e7          	jalr	1972(ra) # 800056c0 <_Z11printStringPKc>
        printInt(sleep_time);
    80005f14:	00000613          	li	a2,0
    80005f18:	00a00593          	li	a1,10
    80005f1c:	0009051b          	sext.w	a0,s2
    80005f20:	00000097          	auipc	ra,0x0
    80005f24:	950080e7          	jalr	-1712(ra) # 80005870 <_Z8printIntiii>
        printString(" !\n");
    80005f28:	00003517          	auipc	a0,0x3
    80005f2c:	68050513          	addi	a0,a0,1664 # 800095a8 <CONSOLE_STATUS+0x598>
    80005f30:	fffff097          	auipc	ra,0xfffff
    80005f34:	790080e7          	jalr	1936(ra) # 800056c0 <_Z11printStringPKc>
        time_sleep(sleep_time);
    80005f38:	00090513          	mv	a0,s2
    80005f3c:	ffffc097          	auipc	ra,0xffffc
    80005f40:	9b0080e7          	jalr	-1616(ra) # 800018ec <_Z10time_sleepm>
    while (--i > 0) {
    80005f44:	fb9ff06f          	j	80005efc <_ZL9sleepyRunPv+0x20>
    }
    finished[sleep_time/10-1] = true;
    80005f48:	00a00793          	li	a5,10
    80005f4c:	02f95933          	divu	s2,s2,a5
    80005f50:	fff90913          	addi	s2,s2,-1
    80005f54:	00006797          	auipc	a5,0x6
    80005f58:	f9478793          	addi	a5,a5,-108 # 8000bee8 <_ZL8finished>
    80005f5c:	01278933          	add	s2,a5,s2
    80005f60:	00100793          	li	a5,1
    80005f64:	00f90023          	sb	a5,0(s2)
}
    80005f68:	01813083          	ld	ra,24(sp)
    80005f6c:	01013403          	ld	s0,16(sp)
    80005f70:	00813483          	ld	s1,8(sp)
    80005f74:	00013903          	ld	s2,0(sp)
    80005f78:	02010113          	addi	sp,sp,32
    80005f7c:	00008067          	ret

0000000080005f80 <_Z12testSleepingv>:

void testSleeping() {
    80005f80:	fc010113          	addi	sp,sp,-64
    80005f84:	02113c23          	sd	ra,56(sp)
    80005f88:	02813823          	sd	s0,48(sp)
    80005f8c:	02913423          	sd	s1,40(sp)
    80005f90:	04010413          	addi	s0,sp,64
    const int sleepy_thread_count = 2;
    time_t sleep_times[sleepy_thread_count] = {10, 20};
    80005f94:	00a00793          	li	a5,10
    80005f98:	fcf43823          	sd	a5,-48(s0)
    80005f9c:	01400793          	li	a5,20
    80005fa0:	fcf43c23          	sd	a5,-40(s0)
    thread_t sleepyThread[sleepy_thread_count];

    for (int i = 0; i < sleepy_thread_count; i++) {
    80005fa4:	00000493          	li	s1,0
    80005fa8:	02c0006f          	j	80005fd4 <_Z12testSleepingv+0x54>
        thread_create(&sleepyThread[i], sleepyRun, sleep_times + i);
    80005fac:	00349793          	slli	a5,s1,0x3
    80005fb0:	fd040613          	addi	a2,s0,-48
    80005fb4:	00f60633          	add	a2,a2,a5
    80005fb8:	00000597          	auipc	a1,0x0
    80005fbc:	f2458593          	addi	a1,a1,-220 # 80005edc <_ZL9sleepyRunPv>
    80005fc0:	fc040513          	addi	a0,s0,-64
    80005fc4:	00f50533          	add	a0,a0,a5
    80005fc8:	ffffb097          	auipc	ra,0xffffb
    80005fcc:	6a4080e7          	jalr	1700(ra) # 8000166c <_Z13thread_createPP7_threadPFvPvES2_>
    for (int i = 0; i < sleepy_thread_count; i++) {
    80005fd0:	0014849b          	addiw	s1,s1,1
    80005fd4:	00100793          	li	a5,1
    80005fd8:	fc97dae3          	bge	a5,s1,80005fac <_Z12testSleepingv+0x2c>
    }

    while (!(finished[0] && finished[1])) {}
    80005fdc:	00006797          	auipc	a5,0x6
    80005fe0:	f0c7c783          	lbu	a5,-244(a5) # 8000bee8 <_ZL8finished>
    80005fe4:	fe078ce3          	beqz	a5,80005fdc <_Z12testSleepingv+0x5c>
    80005fe8:	00006797          	auipc	a5,0x6
    80005fec:	f017c783          	lbu	a5,-255(a5) # 8000bee9 <_ZL8finished+0x1>
    80005ff0:	fe0786e3          	beqz	a5,80005fdc <_Z12testSleepingv+0x5c>
}
    80005ff4:	03813083          	ld	ra,56(sp)
    80005ff8:	03013403          	ld	s0,48(sp)
    80005ffc:	02813483          	ld	s1,40(sp)
    80006000:	04010113          	addi	sp,sp,64
    80006004:	00008067          	ret

0000000080006008 <_ZL9fibonaccim>:
static volatile bool finishedA = false;
static volatile bool finishedB = false;
static volatile bool finishedC = false;
static volatile bool finishedD = false;

static uint64 fibonacci(uint64 n) {
    80006008:	fe010113          	addi	sp,sp,-32
    8000600c:	00113c23          	sd	ra,24(sp)
    80006010:	00813823          	sd	s0,16(sp)
    80006014:	00913423          	sd	s1,8(sp)
    80006018:	01213023          	sd	s2,0(sp)
    8000601c:	02010413          	addi	s0,sp,32
    80006020:	00050493          	mv	s1,a0
    if (n == 0 || n == 1) { return n; }
    80006024:	00100793          	li	a5,1
    80006028:	02a7f863          	bgeu	a5,a0,80006058 <_ZL9fibonaccim+0x50>
    if (n % 10 == 0) { thread_dispatch(); }
    8000602c:	00a00793          	li	a5,10
    80006030:	02f577b3          	remu	a5,a0,a5
    80006034:	02078e63          	beqz	a5,80006070 <_ZL9fibonaccim+0x68>
    return fibonacci(n - 1) + fibonacci(n - 2);
    80006038:	fff48513          	addi	a0,s1,-1
    8000603c:	00000097          	auipc	ra,0x0
    80006040:	fcc080e7          	jalr	-52(ra) # 80006008 <_ZL9fibonaccim>
    80006044:	00050913          	mv	s2,a0
    80006048:	ffe48513          	addi	a0,s1,-2
    8000604c:	00000097          	auipc	ra,0x0
    80006050:	fbc080e7          	jalr	-68(ra) # 80006008 <_ZL9fibonaccim>
    80006054:	00a90533          	add	a0,s2,a0
}
    80006058:	01813083          	ld	ra,24(sp)
    8000605c:	01013403          	ld	s0,16(sp)
    80006060:	00813483          	ld	s1,8(sp)
    80006064:	00013903          	ld	s2,0(sp)
    80006068:	02010113          	addi	sp,sp,32
    8000606c:	00008067          	ret
    if (n % 10 == 0) { thread_dispatch(); }
    80006070:	ffffb097          	auipc	ra,0xffffb
    80006074:	6b4080e7          	jalr	1716(ra) # 80001724 <_Z15thread_dispatchv>
    80006078:	fc1ff06f          	j	80006038 <_ZL9fibonaccim+0x30>

000000008000607c <_ZL11workerBodyDPv>:
    printString("A finished!\n");
    finishedC = true;
    thread_dispatch();
}

static void workerBodyD(void* arg) {
    8000607c:	fe010113          	addi	sp,sp,-32
    80006080:	00113c23          	sd	ra,24(sp)
    80006084:	00813823          	sd	s0,16(sp)
    80006088:	00913423          	sd	s1,8(sp)
    8000608c:	01213023          	sd	s2,0(sp)
    80006090:	02010413          	addi	s0,sp,32
    uint8 i = 10;
    80006094:	00a00493          	li	s1,10
    80006098:	0400006f          	j	800060d8 <_ZL11workerBodyDPv+0x5c>
    for (; i < 13; i++) {
        printString("D: i="); printInt(i); printString("\n");
    8000609c:	00003517          	auipc	a0,0x3
    800060a0:	1dc50513          	addi	a0,a0,476 # 80009278 <CONSOLE_STATUS+0x268>
    800060a4:	fffff097          	auipc	ra,0xfffff
    800060a8:	61c080e7          	jalr	1564(ra) # 800056c0 <_Z11printStringPKc>
    800060ac:	00000613          	li	a2,0
    800060b0:	00a00593          	li	a1,10
    800060b4:	00048513          	mv	a0,s1
    800060b8:	fffff097          	auipc	ra,0xfffff
    800060bc:	7b8080e7          	jalr	1976(ra) # 80005870 <_Z8printIntiii>
    800060c0:	00003517          	auipc	a0,0x3
    800060c4:	3a850513          	addi	a0,a0,936 # 80009468 <CONSOLE_STATUS+0x458>
    800060c8:	fffff097          	auipc	ra,0xfffff
    800060cc:	5f8080e7          	jalr	1528(ra) # 800056c0 <_Z11printStringPKc>
    for (; i < 13; i++) {
    800060d0:	0014849b          	addiw	s1,s1,1
    800060d4:	0ff4f493          	andi	s1,s1,255
    800060d8:	00c00793          	li	a5,12
    800060dc:	fc97f0e3          	bgeu	a5,s1,8000609c <_ZL11workerBodyDPv+0x20>
    }

    printString("D: dispatch\n");
    800060e0:	00003517          	auipc	a0,0x3
    800060e4:	1a050513          	addi	a0,a0,416 # 80009280 <CONSOLE_STATUS+0x270>
    800060e8:	fffff097          	auipc	ra,0xfffff
    800060ec:	5d8080e7          	jalr	1496(ra) # 800056c0 <_Z11printStringPKc>
    __asm__ ("li t1, 5");
    800060f0:	00500313          	li	t1,5
    thread_dispatch();
    800060f4:	ffffb097          	auipc	ra,0xffffb
    800060f8:	630080e7          	jalr	1584(ra) # 80001724 <_Z15thread_dispatchv>

    uint64 result = fibonacci(16);
    800060fc:	01000513          	li	a0,16
    80006100:	00000097          	auipc	ra,0x0
    80006104:	f08080e7          	jalr	-248(ra) # 80006008 <_ZL9fibonaccim>
    80006108:	00050913          	mv	s2,a0
    printString("D: fibonaci="); printInt(result); printString("\n");
    8000610c:	00003517          	auipc	a0,0x3
    80006110:	18450513          	addi	a0,a0,388 # 80009290 <CONSOLE_STATUS+0x280>
    80006114:	fffff097          	auipc	ra,0xfffff
    80006118:	5ac080e7          	jalr	1452(ra) # 800056c0 <_Z11printStringPKc>
    8000611c:	00000613          	li	a2,0
    80006120:	00a00593          	li	a1,10
    80006124:	0009051b          	sext.w	a0,s2
    80006128:	fffff097          	auipc	ra,0xfffff
    8000612c:	748080e7          	jalr	1864(ra) # 80005870 <_Z8printIntiii>
    80006130:	00003517          	auipc	a0,0x3
    80006134:	33850513          	addi	a0,a0,824 # 80009468 <CONSOLE_STATUS+0x458>
    80006138:	fffff097          	auipc	ra,0xfffff
    8000613c:	588080e7          	jalr	1416(ra) # 800056c0 <_Z11printStringPKc>
    80006140:	0400006f          	j	80006180 <_ZL11workerBodyDPv+0x104>

    for (; i < 16; i++) {
        printString("D: i="); printInt(i); printString("\n");
    80006144:	00003517          	auipc	a0,0x3
    80006148:	13450513          	addi	a0,a0,308 # 80009278 <CONSOLE_STATUS+0x268>
    8000614c:	fffff097          	auipc	ra,0xfffff
    80006150:	574080e7          	jalr	1396(ra) # 800056c0 <_Z11printStringPKc>
    80006154:	00000613          	li	a2,0
    80006158:	00a00593          	li	a1,10
    8000615c:	00048513          	mv	a0,s1
    80006160:	fffff097          	auipc	ra,0xfffff
    80006164:	710080e7          	jalr	1808(ra) # 80005870 <_Z8printIntiii>
    80006168:	00003517          	auipc	a0,0x3
    8000616c:	30050513          	addi	a0,a0,768 # 80009468 <CONSOLE_STATUS+0x458>
    80006170:	fffff097          	auipc	ra,0xfffff
    80006174:	550080e7          	jalr	1360(ra) # 800056c0 <_Z11printStringPKc>
    for (; i < 16; i++) {
    80006178:	0014849b          	addiw	s1,s1,1
    8000617c:	0ff4f493          	andi	s1,s1,255
    80006180:	00f00793          	li	a5,15
    80006184:	fc97f0e3          	bgeu	a5,s1,80006144 <_ZL11workerBodyDPv+0xc8>
    }

    printString("D finished!\n");
    80006188:	00003517          	auipc	a0,0x3
    8000618c:	11850513          	addi	a0,a0,280 # 800092a0 <CONSOLE_STATUS+0x290>
    80006190:	fffff097          	auipc	ra,0xfffff
    80006194:	530080e7          	jalr	1328(ra) # 800056c0 <_Z11printStringPKc>
    finishedD = true;
    80006198:	00100793          	li	a5,1
    8000619c:	00006717          	auipc	a4,0x6
    800061a0:	d4f70723          	sb	a5,-690(a4) # 8000beea <_ZL9finishedD>
    thread_dispatch();
    800061a4:	ffffb097          	auipc	ra,0xffffb
    800061a8:	580080e7          	jalr	1408(ra) # 80001724 <_Z15thread_dispatchv>
}
    800061ac:	01813083          	ld	ra,24(sp)
    800061b0:	01013403          	ld	s0,16(sp)
    800061b4:	00813483          	ld	s1,8(sp)
    800061b8:	00013903          	ld	s2,0(sp)
    800061bc:	02010113          	addi	sp,sp,32
    800061c0:	00008067          	ret

00000000800061c4 <_ZL11workerBodyCPv>:
static void workerBodyC(void* arg) {
    800061c4:	fe010113          	addi	sp,sp,-32
    800061c8:	00113c23          	sd	ra,24(sp)
    800061cc:	00813823          	sd	s0,16(sp)
    800061d0:	00913423          	sd	s1,8(sp)
    800061d4:	01213023          	sd	s2,0(sp)
    800061d8:	02010413          	addi	s0,sp,32
    uint8 i = 0;
    800061dc:	00000493          	li	s1,0
    800061e0:	0400006f          	j	80006220 <_ZL11workerBodyCPv+0x5c>
        printString("C: i="); printInt(i); printString("\n");
    800061e4:	00003517          	auipc	a0,0x3
    800061e8:	06450513          	addi	a0,a0,100 # 80009248 <CONSOLE_STATUS+0x238>
    800061ec:	fffff097          	auipc	ra,0xfffff
    800061f0:	4d4080e7          	jalr	1236(ra) # 800056c0 <_Z11printStringPKc>
    800061f4:	00000613          	li	a2,0
    800061f8:	00a00593          	li	a1,10
    800061fc:	00048513          	mv	a0,s1
    80006200:	fffff097          	auipc	ra,0xfffff
    80006204:	670080e7          	jalr	1648(ra) # 80005870 <_Z8printIntiii>
    80006208:	00003517          	auipc	a0,0x3
    8000620c:	26050513          	addi	a0,a0,608 # 80009468 <CONSOLE_STATUS+0x458>
    80006210:	fffff097          	auipc	ra,0xfffff
    80006214:	4b0080e7          	jalr	1200(ra) # 800056c0 <_Z11printStringPKc>
    for (; i < 3; i++) {
    80006218:	0014849b          	addiw	s1,s1,1
    8000621c:	0ff4f493          	andi	s1,s1,255
    80006220:	00200793          	li	a5,2
    80006224:	fc97f0e3          	bgeu	a5,s1,800061e4 <_ZL11workerBodyCPv+0x20>
    printString("C: dispatch\n");
    80006228:	00003517          	auipc	a0,0x3
    8000622c:	02850513          	addi	a0,a0,40 # 80009250 <CONSOLE_STATUS+0x240>
    80006230:	fffff097          	auipc	ra,0xfffff
    80006234:	490080e7          	jalr	1168(ra) # 800056c0 <_Z11printStringPKc>
    __asm__ ("li t1, 7");
    80006238:	00700313          	li	t1,7
    thread_dispatch();
    8000623c:	ffffb097          	auipc	ra,0xffffb
    80006240:	4e8080e7          	jalr	1256(ra) # 80001724 <_Z15thread_dispatchv>
    __asm__ ("mv %[t1], t1" : [t1] "=r"(t1));
    80006244:	00030913          	mv	s2,t1
    printString("C: t1="); printInt(t1); printString("\n");
    80006248:	00003517          	auipc	a0,0x3
    8000624c:	01850513          	addi	a0,a0,24 # 80009260 <CONSOLE_STATUS+0x250>
    80006250:	fffff097          	auipc	ra,0xfffff
    80006254:	470080e7          	jalr	1136(ra) # 800056c0 <_Z11printStringPKc>
    80006258:	00000613          	li	a2,0
    8000625c:	00a00593          	li	a1,10
    80006260:	0009051b          	sext.w	a0,s2
    80006264:	fffff097          	auipc	ra,0xfffff
    80006268:	60c080e7          	jalr	1548(ra) # 80005870 <_Z8printIntiii>
    8000626c:	00003517          	auipc	a0,0x3
    80006270:	1fc50513          	addi	a0,a0,508 # 80009468 <CONSOLE_STATUS+0x458>
    80006274:	fffff097          	auipc	ra,0xfffff
    80006278:	44c080e7          	jalr	1100(ra) # 800056c0 <_Z11printStringPKc>
    uint64 result = fibonacci(12);
    8000627c:	00c00513          	li	a0,12
    80006280:	00000097          	auipc	ra,0x0
    80006284:	d88080e7          	jalr	-632(ra) # 80006008 <_ZL9fibonaccim>
    80006288:	00050913          	mv	s2,a0
    printString("C: fibonaci="); printInt(result); printString("\n");
    8000628c:	00003517          	auipc	a0,0x3
    80006290:	fdc50513          	addi	a0,a0,-36 # 80009268 <CONSOLE_STATUS+0x258>
    80006294:	fffff097          	auipc	ra,0xfffff
    80006298:	42c080e7          	jalr	1068(ra) # 800056c0 <_Z11printStringPKc>
    8000629c:	00000613          	li	a2,0
    800062a0:	00a00593          	li	a1,10
    800062a4:	0009051b          	sext.w	a0,s2
    800062a8:	fffff097          	auipc	ra,0xfffff
    800062ac:	5c8080e7          	jalr	1480(ra) # 80005870 <_Z8printIntiii>
    800062b0:	00003517          	auipc	a0,0x3
    800062b4:	1b850513          	addi	a0,a0,440 # 80009468 <CONSOLE_STATUS+0x458>
    800062b8:	fffff097          	auipc	ra,0xfffff
    800062bc:	408080e7          	jalr	1032(ra) # 800056c0 <_Z11printStringPKc>
    800062c0:	0400006f          	j	80006300 <_ZL11workerBodyCPv+0x13c>
        printString("C: i="); printInt(i); printString("\n");
    800062c4:	00003517          	auipc	a0,0x3
    800062c8:	f8450513          	addi	a0,a0,-124 # 80009248 <CONSOLE_STATUS+0x238>
    800062cc:	fffff097          	auipc	ra,0xfffff
    800062d0:	3f4080e7          	jalr	1012(ra) # 800056c0 <_Z11printStringPKc>
    800062d4:	00000613          	li	a2,0
    800062d8:	00a00593          	li	a1,10
    800062dc:	00048513          	mv	a0,s1
    800062e0:	fffff097          	auipc	ra,0xfffff
    800062e4:	590080e7          	jalr	1424(ra) # 80005870 <_Z8printIntiii>
    800062e8:	00003517          	auipc	a0,0x3
    800062ec:	18050513          	addi	a0,a0,384 # 80009468 <CONSOLE_STATUS+0x458>
    800062f0:	fffff097          	auipc	ra,0xfffff
    800062f4:	3d0080e7          	jalr	976(ra) # 800056c0 <_Z11printStringPKc>
    for (; i < 6; i++) {
    800062f8:	0014849b          	addiw	s1,s1,1
    800062fc:	0ff4f493          	andi	s1,s1,255
    80006300:	00500793          	li	a5,5
    80006304:	fc97f0e3          	bgeu	a5,s1,800062c4 <_ZL11workerBodyCPv+0x100>
    printString("A finished!\n");
    80006308:	00003517          	auipc	a0,0x3
    8000630c:	f1850513          	addi	a0,a0,-232 # 80009220 <CONSOLE_STATUS+0x210>
    80006310:	fffff097          	auipc	ra,0xfffff
    80006314:	3b0080e7          	jalr	944(ra) # 800056c0 <_Z11printStringPKc>
    finishedC = true;
    80006318:	00100793          	li	a5,1
    8000631c:	00006717          	auipc	a4,0x6
    80006320:	bcf707a3          	sb	a5,-1073(a4) # 8000beeb <_ZL9finishedC>
    thread_dispatch();
    80006324:	ffffb097          	auipc	ra,0xffffb
    80006328:	400080e7          	jalr	1024(ra) # 80001724 <_Z15thread_dispatchv>
}
    8000632c:	01813083          	ld	ra,24(sp)
    80006330:	01013403          	ld	s0,16(sp)
    80006334:	00813483          	ld	s1,8(sp)
    80006338:	00013903          	ld	s2,0(sp)
    8000633c:	02010113          	addi	sp,sp,32
    80006340:	00008067          	ret

0000000080006344 <_ZL11workerBodyBPv>:
static void workerBodyB(void* arg) {
    80006344:	fe010113          	addi	sp,sp,-32
    80006348:	00113c23          	sd	ra,24(sp)
    8000634c:	00813823          	sd	s0,16(sp)
    80006350:	00913423          	sd	s1,8(sp)
    80006354:	01213023          	sd	s2,0(sp)
    80006358:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 16; i++) {
    8000635c:	00000913          	li	s2,0
    80006360:	0400006f          	j	800063a0 <_ZL11workerBodyBPv+0x5c>
            thread_dispatch();
    80006364:	ffffb097          	auipc	ra,0xffffb
    80006368:	3c0080e7          	jalr	960(ra) # 80001724 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    8000636c:	00148493          	addi	s1,s1,1
    80006370:	000027b7          	lui	a5,0x2
    80006374:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    80006378:	0097ee63          	bltu	a5,s1,80006394 <_ZL11workerBodyBPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    8000637c:	00000713          	li	a4,0
    80006380:	000077b7          	lui	a5,0x7
    80006384:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    80006388:	fce7eee3          	bltu	a5,a4,80006364 <_ZL11workerBodyBPv+0x20>
    8000638c:	00170713          	addi	a4,a4,1
    80006390:	ff1ff06f          	j	80006380 <_ZL11workerBodyBPv+0x3c>
        if (i == 10) {
    80006394:	00a00793          	li	a5,10
    80006398:	04f90663          	beq	s2,a5,800063e4 <_ZL11workerBodyBPv+0xa0>
    for (uint64 i = 0; i < 16; i++) {
    8000639c:	00190913          	addi	s2,s2,1
    800063a0:	00f00793          	li	a5,15
    800063a4:	0527e463          	bltu	a5,s2,800063ec <_ZL11workerBodyBPv+0xa8>
        printString("B: i="); printInt(i); printString("\n");
    800063a8:	00003517          	auipc	a0,0x3
    800063ac:	e8850513          	addi	a0,a0,-376 # 80009230 <CONSOLE_STATUS+0x220>
    800063b0:	fffff097          	auipc	ra,0xfffff
    800063b4:	310080e7          	jalr	784(ra) # 800056c0 <_Z11printStringPKc>
    800063b8:	00000613          	li	a2,0
    800063bc:	00a00593          	li	a1,10
    800063c0:	0009051b          	sext.w	a0,s2
    800063c4:	fffff097          	auipc	ra,0xfffff
    800063c8:	4ac080e7          	jalr	1196(ra) # 80005870 <_Z8printIntiii>
    800063cc:	00003517          	auipc	a0,0x3
    800063d0:	09c50513          	addi	a0,a0,156 # 80009468 <CONSOLE_STATUS+0x458>
    800063d4:	fffff097          	auipc	ra,0xfffff
    800063d8:	2ec080e7          	jalr	748(ra) # 800056c0 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    800063dc:	00000493          	li	s1,0
    800063e0:	f91ff06f          	j	80006370 <_ZL11workerBodyBPv+0x2c>
            asm volatile("csrr t6, sepc");
    800063e4:	14102ff3          	csrr	t6,sepc
    800063e8:	fb5ff06f          	j	8000639c <_ZL11workerBodyBPv+0x58>
    printString("B finished!\n");
    800063ec:	00003517          	auipc	a0,0x3
    800063f0:	e4c50513          	addi	a0,a0,-436 # 80009238 <CONSOLE_STATUS+0x228>
    800063f4:	fffff097          	auipc	ra,0xfffff
    800063f8:	2cc080e7          	jalr	716(ra) # 800056c0 <_Z11printStringPKc>
    finishedB = true;
    800063fc:	00100793          	li	a5,1
    80006400:	00006717          	auipc	a4,0x6
    80006404:	aef70623          	sb	a5,-1300(a4) # 8000beec <_ZL9finishedB>
    thread_dispatch();
    80006408:	ffffb097          	auipc	ra,0xffffb
    8000640c:	31c080e7          	jalr	796(ra) # 80001724 <_Z15thread_dispatchv>
}
    80006410:	01813083          	ld	ra,24(sp)
    80006414:	01013403          	ld	s0,16(sp)
    80006418:	00813483          	ld	s1,8(sp)
    8000641c:	00013903          	ld	s2,0(sp)
    80006420:	02010113          	addi	sp,sp,32
    80006424:	00008067          	ret

0000000080006428 <_ZL11workerBodyAPv>:
static void workerBodyA(void* arg) {
    80006428:	fe010113          	addi	sp,sp,-32
    8000642c:	00113c23          	sd	ra,24(sp)
    80006430:	00813823          	sd	s0,16(sp)
    80006434:	00913423          	sd	s1,8(sp)
    80006438:	01213023          	sd	s2,0(sp)
    8000643c:	02010413          	addi	s0,sp,32
    for (uint64 i = 0; i < 10; i++) {
    80006440:	00000913          	li	s2,0
    80006444:	0380006f          	j	8000647c <_ZL11workerBodyAPv+0x54>
            thread_dispatch();
    80006448:	ffffb097          	auipc	ra,0xffffb
    8000644c:	2dc080e7          	jalr	732(ra) # 80001724 <_Z15thread_dispatchv>
        for (uint64 j = 0; j < 10000; j++) {
    80006450:	00148493          	addi	s1,s1,1
    80006454:	000027b7          	lui	a5,0x2
    80006458:	70f78793          	addi	a5,a5,1807 # 270f <_entry-0x7fffd8f1>
    8000645c:	0097ee63          	bltu	a5,s1,80006478 <_ZL11workerBodyAPv+0x50>
            for (uint64 k = 0; k < 30000; k++) { /* busy wait */ }
    80006460:	00000713          	li	a4,0
    80006464:	000077b7          	lui	a5,0x7
    80006468:	52f78793          	addi	a5,a5,1327 # 752f <_entry-0x7fff8ad1>
    8000646c:	fce7eee3          	bltu	a5,a4,80006448 <_ZL11workerBodyAPv+0x20>
    80006470:	00170713          	addi	a4,a4,1
    80006474:	ff1ff06f          	j	80006464 <_ZL11workerBodyAPv+0x3c>
    for (uint64 i = 0; i < 10; i++) {
    80006478:	00190913          	addi	s2,s2,1
    8000647c:	00900793          	li	a5,9
    80006480:	0527e063          	bltu	a5,s2,800064c0 <_ZL11workerBodyAPv+0x98>
        printString("A: i="); printInt(i); printString("\n");
    80006484:	00003517          	auipc	a0,0x3
    80006488:	d9450513          	addi	a0,a0,-620 # 80009218 <CONSOLE_STATUS+0x208>
    8000648c:	fffff097          	auipc	ra,0xfffff
    80006490:	234080e7          	jalr	564(ra) # 800056c0 <_Z11printStringPKc>
    80006494:	00000613          	li	a2,0
    80006498:	00a00593          	li	a1,10
    8000649c:	0009051b          	sext.w	a0,s2
    800064a0:	fffff097          	auipc	ra,0xfffff
    800064a4:	3d0080e7          	jalr	976(ra) # 80005870 <_Z8printIntiii>
    800064a8:	00003517          	auipc	a0,0x3
    800064ac:	fc050513          	addi	a0,a0,-64 # 80009468 <CONSOLE_STATUS+0x458>
    800064b0:	fffff097          	auipc	ra,0xfffff
    800064b4:	210080e7          	jalr	528(ra) # 800056c0 <_Z11printStringPKc>
        for (uint64 j = 0; j < 10000; j++) {
    800064b8:	00000493          	li	s1,0
    800064bc:	f99ff06f          	j	80006454 <_ZL11workerBodyAPv+0x2c>
    printString("A finished!\n");
    800064c0:	00003517          	auipc	a0,0x3
    800064c4:	d6050513          	addi	a0,a0,-672 # 80009220 <CONSOLE_STATUS+0x210>
    800064c8:	fffff097          	auipc	ra,0xfffff
    800064cc:	1f8080e7          	jalr	504(ra) # 800056c0 <_Z11printStringPKc>
    finishedA = true;
    800064d0:	00100793          	li	a5,1
    800064d4:	00006717          	auipc	a4,0x6
    800064d8:	a0f70ca3          	sb	a5,-1511(a4) # 8000beed <_ZL9finishedA>
}
    800064dc:	01813083          	ld	ra,24(sp)
    800064e0:	01013403          	ld	s0,16(sp)
    800064e4:	00813483          	ld	s1,8(sp)
    800064e8:	00013903          	ld	s2,0(sp)
    800064ec:	02010113          	addi	sp,sp,32
    800064f0:	00008067          	ret

00000000800064f4 <_Z16System_Mode_testv>:


void System_Mode_test() {
    800064f4:	fd010113          	addi	sp,sp,-48
    800064f8:	02113423          	sd	ra,40(sp)
    800064fc:	02813023          	sd	s0,32(sp)
    80006500:	03010413          	addi	s0,sp,48
    thread_t threads[4];
    thread_create(&threads[0], workerBodyA, nullptr);
    80006504:	00000613          	li	a2,0
    80006508:	00000597          	auipc	a1,0x0
    8000650c:	f2058593          	addi	a1,a1,-224 # 80006428 <_ZL11workerBodyAPv>
    80006510:	fd040513          	addi	a0,s0,-48
    80006514:	ffffb097          	auipc	ra,0xffffb
    80006518:	158080e7          	jalr	344(ra) # 8000166c <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadA created\n");
    8000651c:	00003517          	auipc	a0,0x3
    80006520:	d9450513          	addi	a0,a0,-620 # 800092b0 <CONSOLE_STATUS+0x2a0>
    80006524:	fffff097          	auipc	ra,0xfffff
    80006528:	19c080e7          	jalr	412(ra) # 800056c0 <_Z11printStringPKc>

    thread_create(&threads[1], workerBodyB, nullptr);
    8000652c:	00000613          	li	a2,0
    80006530:	00000597          	auipc	a1,0x0
    80006534:	e1458593          	addi	a1,a1,-492 # 80006344 <_ZL11workerBodyBPv>
    80006538:	fd840513          	addi	a0,s0,-40
    8000653c:	ffffb097          	auipc	ra,0xffffb
    80006540:	130080e7          	jalr	304(ra) # 8000166c <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadB created\n");
    80006544:	00003517          	auipc	a0,0x3
    80006548:	d8450513          	addi	a0,a0,-636 # 800092c8 <CONSOLE_STATUS+0x2b8>
    8000654c:	fffff097          	auipc	ra,0xfffff
    80006550:	174080e7          	jalr	372(ra) # 800056c0 <_Z11printStringPKc>

    thread_create(&threads[2], workerBodyC, nullptr);
    80006554:	00000613          	li	a2,0
    80006558:	00000597          	auipc	a1,0x0
    8000655c:	c6c58593          	addi	a1,a1,-916 # 800061c4 <_ZL11workerBodyCPv>
    80006560:	fe040513          	addi	a0,s0,-32
    80006564:	ffffb097          	auipc	ra,0xffffb
    80006568:	108080e7          	jalr	264(ra) # 8000166c <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadC created\n");
    8000656c:	00003517          	auipc	a0,0x3
    80006570:	d7450513          	addi	a0,a0,-652 # 800092e0 <CONSOLE_STATUS+0x2d0>
    80006574:	fffff097          	auipc	ra,0xfffff
    80006578:	14c080e7          	jalr	332(ra) # 800056c0 <_Z11printStringPKc>

    thread_create(&threads[3], workerBodyD, nullptr);
    8000657c:	00000613          	li	a2,0
    80006580:	00000597          	auipc	a1,0x0
    80006584:	afc58593          	addi	a1,a1,-1284 # 8000607c <_ZL11workerBodyDPv>
    80006588:	fe840513          	addi	a0,s0,-24
    8000658c:	ffffb097          	auipc	ra,0xffffb
    80006590:	0e0080e7          	jalr	224(ra) # 8000166c <_Z13thread_createPP7_threadPFvPvES2_>
    printString("ThreadD created\n");
    80006594:	00003517          	auipc	a0,0x3
    80006598:	d6450513          	addi	a0,a0,-668 # 800092f8 <CONSOLE_STATUS+0x2e8>
    8000659c:	fffff097          	auipc	ra,0xfffff
    800065a0:	124080e7          	jalr	292(ra) # 800056c0 <_Z11printStringPKc>
    800065a4:	00c0006f          	j	800065b0 <_Z16System_Mode_testv+0xbc>

    while (!(finishedA && finishedB && finishedC && finishedD)) {
        thread_dispatch();
    800065a8:	ffffb097          	auipc	ra,0xffffb
    800065ac:	17c080e7          	jalr	380(ra) # 80001724 <_Z15thread_dispatchv>
    while (!(finishedA && finishedB && finishedC && finishedD)) {
    800065b0:	00006797          	auipc	a5,0x6
    800065b4:	93d7c783          	lbu	a5,-1731(a5) # 8000beed <_ZL9finishedA>
    800065b8:	fe0788e3          	beqz	a5,800065a8 <_Z16System_Mode_testv+0xb4>
    800065bc:	00006797          	auipc	a5,0x6
    800065c0:	9307c783          	lbu	a5,-1744(a5) # 8000beec <_ZL9finishedB>
    800065c4:	fe0782e3          	beqz	a5,800065a8 <_Z16System_Mode_testv+0xb4>
    800065c8:	00006797          	auipc	a5,0x6
    800065cc:	9237c783          	lbu	a5,-1757(a5) # 8000beeb <_ZL9finishedC>
    800065d0:	fc078ce3          	beqz	a5,800065a8 <_Z16System_Mode_testv+0xb4>
    800065d4:	00006797          	auipc	a5,0x6
    800065d8:	9167c783          	lbu	a5,-1770(a5) # 8000beea <_ZL9finishedD>
    800065dc:	fc0786e3          	beqz	a5,800065a8 <_Z16System_Mode_testv+0xb4>
    }

}
    800065e0:	02813083          	ld	ra,40(sp)
    800065e4:	02013403          	ld	s0,32(sp)
    800065e8:	03010113          	addi	sp,sp,48
    800065ec:	00008067          	ret

00000000800065f0 <_ZN6BufferC1Ei>:
#include "buffer.hpp"

Buffer::Buffer(int _cap) : cap(_cap + 1), head(0), tail(0) {
    800065f0:	fe010113          	addi	sp,sp,-32
    800065f4:	00113c23          	sd	ra,24(sp)
    800065f8:	00813823          	sd	s0,16(sp)
    800065fc:	00913423          	sd	s1,8(sp)
    80006600:	01213023          	sd	s2,0(sp)
    80006604:	02010413          	addi	s0,sp,32
    80006608:	00050493          	mv	s1,a0
    8000660c:	00058913          	mv	s2,a1
    80006610:	0015879b          	addiw	a5,a1,1
    80006614:	0007851b          	sext.w	a0,a5
    80006618:	00f4a023          	sw	a5,0(s1)
    8000661c:	0004a823          	sw	zero,16(s1)
    80006620:	0004aa23          	sw	zero,20(s1)
    buffer = (int *)mem_alloc(sizeof(int) * cap);
    80006624:	00251513          	slli	a0,a0,0x2
    80006628:	ffffb097          	auipc	ra,0xffffb
    8000662c:	fdc080e7          	jalr	-36(ra) # 80001604 <_Z9mem_allocm>
    80006630:	00a4b423          	sd	a0,8(s1)
    sem_open(&itemAvailable, 0);
    80006634:	00000593          	li	a1,0
    80006638:	02048513          	addi	a0,s1,32
    8000663c:	ffffb097          	auipc	ra,0xffffb
    80006640:	12c080e7          	jalr	300(ra) # 80001768 <_Z8sem_openPP4_semj>
    sem_open(&spaceAvailable, _cap);
    80006644:	00090593          	mv	a1,s2
    80006648:	01848513          	addi	a0,s1,24
    8000664c:	ffffb097          	auipc	ra,0xffffb
    80006650:	11c080e7          	jalr	284(ra) # 80001768 <_Z8sem_openPP4_semj>
    sem_open(&mutexHead, 1);
    80006654:	00100593          	li	a1,1
    80006658:	02848513          	addi	a0,s1,40
    8000665c:	ffffb097          	auipc	ra,0xffffb
    80006660:	10c080e7          	jalr	268(ra) # 80001768 <_Z8sem_openPP4_semj>
    sem_open(&mutexTail, 1);
    80006664:	00100593          	li	a1,1
    80006668:	03048513          	addi	a0,s1,48
    8000666c:	ffffb097          	auipc	ra,0xffffb
    80006670:	0fc080e7          	jalr	252(ra) # 80001768 <_Z8sem_openPP4_semj>
}
    80006674:	01813083          	ld	ra,24(sp)
    80006678:	01013403          	ld	s0,16(sp)
    8000667c:	00813483          	ld	s1,8(sp)
    80006680:	00013903          	ld	s2,0(sp)
    80006684:	02010113          	addi	sp,sp,32
    80006688:	00008067          	ret

000000008000668c <_ZN6Buffer3putEi>:
    sem_close(spaceAvailable);
    sem_close(mutexTail);
    sem_close(mutexHead);
}

void Buffer::put(int val) {
    8000668c:	fe010113          	addi	sp,sp,-32
    80006690:	00113c23          	sd	ra,24(sp)
    80006694:	00813823          	sd	s0,16(sp)
    80006698:	00913423          	sd	s1,8(sp)
    8000669c:	01213023          	sd	s2,0(sp)
    800066a0:	02010413          	addi	s0,sp,32
    800066a4:	00050493          	mv	s1,a0
    800066a8:	00058913          	mv	s2,a1
    sem_wait(spaceAvailable);
    800066ac:	01853503          	ld	a0,24(a0)
    800066b0:	ffffb097          	auipc	ra,0xffffb
    800066b4:	134080e7          	jalr	308(ra) # 800017e4 <_Z8sem_waitP4_sem>

    sem_wait(mutexTail);
    800066b8:	0304b503          	ld	a0,48(s1)
    800066bc:	ffffb097          	auipc	ra,0xffffb
    800066c0:	128080e7          	jalr	296(ra) # 800017e4 <_Z8sem_waitP4_sem>
    buffer[tail] = val;
    800066c4:	0084b783          	ld	a5,8(s1)
    800066c8:	0144a703          	lw	a4,20(s1)
    800066cc:	00271713          	slli	a4,a4,0x2
    800066d0:	00e787b3          	add	a5,a5,a4
    800066d4:	0127a023          	sw	s2,0(a5)
    tail = (tail + 1) % cap;
    800066d8:	0144a783          	lw	a5,20(s1)
    800066dc:	0017879b          	addiw	a5,a5,1
    800066e0:	0004a703          	lw	a4,0(s1)
    800066e4:	02e7e7bb          	remw	a5,a5,a4
    800066e8:	00f4aa23          	sw	a5,20(s1)
    sem_signal(mutexTail);
    800066ec:	0304b503          	ld	a0,48(s1)
    800066f0:	ffffb097          	auipc	ra,0xffffb
    800066f4:	128080e7          	jalr	296(ra) # 80001818 <_Z10sem_signalP4_sem>

    sem_signal(itemAvailable);
    800066f8:	0204b503          	ld	a0,32(s1)
    800066fc:	ffffb097          	auipc	ra,0xffffb
    80006700:	11c080e7          	jalr	284(ra) # 80001818 <_Z10sem_signalP4_sem>

}
    80006704:	01813083          	ld	ra,24(sp)
    80006708:	01013403          	ld	s0,16(sp)
    8000670c:	00813483          	ld	s1,8(sp)
    80006710:	00013903          	ld	s2,0(sp)
    80006714:	02010113          	addi	sp,sp,32
    80006718:	00008067          	ret

000000008000671c <_ZN6Buffer3getEv>:

int Buffer::get() {
    8000671c:	fe010113          	addi	sp,sp,-32
    80006720:	00113c23          	sd	ra,24(sp)
    80006724:	00813823          	sd	s0,16(sp)
    80006728:	00913423          	sd	s1,8(sp)
    8000672c:	01213023          	sd	s2,0(sp)
    80006730:	02010413          	addi	s0,sp,32
    80006734:	00050493          	mv	s1,a0
    sem_wait(itemAvailable);
    80006738:	02053503          	ld	a0,32(a0)
    8000673c:	ffffb097          	auipc	ra,0xffffb
    80006740:	0a8080e7          	jalr	168(ra) # 800017e4 <_Z8sem_waitP4_sem>

    sem_wait(mutexHead);
    80006744:	0284b503          	ld	a0,40(s1)
    80006748:	ffffb097          	auipc	ra,0xffffb
    8000674c:	09c080e7          	jalr	156(ra) # 800017e4 <_Z8sem_waitP4_sem>

    int ret = buffer[head];
    80006750:	0084b703          	ld	a4,8(s1)
    80006754:	0104a783          	lw	a5,16(s1)
    80006758:	00279693          	slli	a3,a5,0x2
    8000675c:	00d70733          	add	a4,a4,a3
    80006760:	00072903          	lw	s2,0(a4)
    head = (head + 1) % cap;
    80006764:	0017879b          	addiw	a5,a5,1
    80006768:	0004a703          	lw	a4,0(s1)
    8000676c:	02e7e7bb          	remw	a5,a5,a4
    80006770:	00f4a823          	sw	a5,16(s1)
    sem_signal(mutexHead);
    80006774:	0284b503          	ld	a0,40(s1)
    80006778:	ffffb097          	auipc	ra,0xffffb
    8000677c:	0a0080e7          	jalr	160(ra) # 80001818 <_Z10sem_signalP4_sem>

    sem_signal(spaceAvailable);
    80006780:	0184b503          	ld	a0,24(s1)
    80006784:	ffffb097          	auipc	ra,0xffffb
    80006788:	094080e7          	jalr	148(ra) # 80001818 <_Z10sem_signalP4_sem>

    return ret;
}
    8000678c:	00090513          	mv	a0,s2
    80006790:	01813083          	ld	ra,24(sp)
    80006794:	01013403          	ld	s0,16(sp)
    80006798:	00813483          	ld	s1,8(sp)
    8000679c:	00013903          	ld	s2,0(sp)
    800067a0:	02010113          	addi	sp,sp,32
    800067a4:	00008067          	ret

00000000800067a8 <_ZN6Buffer6getCntEv>:

int Buffer::getCnt() {
    800067a8:	fe010113          	addi	sp,sp,-32
    800067ac:	00113c23          	sd	ra,24(sp)
    800067b0:	00813823          	sd	s0,16(sp)
    800067b4:	00913423          	sd	s1,8(sp)
    800067b8:	01213023          	sd	s2,0(sp)
    800067bc:	02010413          	addi	s0,sp,32
    800067c0:	00050493          	mv	s1,a0
    int ret;

    sem_wait(mutexHead);
    800067c4:	02853503          	ld	a0,40(a0)
    800067c8:	ffffb097          	auipc	ra,0xffffb
    800067cc:	01c080e7          	jalr	28(ra) # 800017e4 <_Z8sem_waitP4_sem>
    sem_wait(mutexTail);
    800067d0:	0304b503          	ld	a0,48(s1)
    800067d4:	ffffb097          	auipc	ra,0xffffb
    800067d8:	010080e7          	jalr	16(ra) # 800017e4 <_Z8sem_waitP4_sem>

    if (tail >= head) {
    800067dc:	0144a783          	lw	a5,20(s1)
    800067e0:	0104a903          	lw	s2,16(s1)
    800067e4:	0327ce63          	blt	a5,s2,80006820 <_ZN6Buffer6getCntEv+0x78>
        ret = tail - head;
    800067e8:	4127893b          	subw	s2,a5,s2
    } else {
        ret = cap - head + tail;
    }

    sem_signal(mutexTail);
    800067ec:	0304b503          	ld	a0,48(s1)
    800067f0:	ffffb097          	auipc	ra,0xffffb
    800067f4:	028080e7          	jalr	40(ra) # 80001818 <_Z10sem_signalP4_sem>
    sem_signal(mutexHead);
    800067f8:	0284b503          	ld	a0,40(s1)
    800067fc:	ffffb097          	auipc	ra,0xffffb
    80006800:	01c080e7          	jalr	28(ra) # 80001818 <_Z10sem_signalP4_sem>

    return ret;
}
    80006804:	00090513          	mv	a0,s2
    80006808:	01813083          	ld	ra,24(sp)
    8000680c:	01013403          	ld	s0,16(sp)
    80006810:	00813483          	ld	s1,8(sp)
    80006814:	00013903          	ld	s2,0(sp)
    80006818:	02010113          	addi	sp,sp,32
    8000681c:	00008067          	ret
        ret = cap - head + tail;
    80006820:	0004a703          	lw	a4,0(s1)
    80006824:	4127093b          	subw	s2,a4,s2
    80006828:	00f9093b          	addw	s2,s2,a5
    8000682c:	fc1ff06f          	j	800067ec <_ZN6Buffer6getCntEv+0x44>

0000000080006830 <_ZN6BufferD1Ev>:
Buffer::~Buffer() {
    80006830:	fe010113          	addi	sp,sp,-32
    80006834:	00113c23          	sd	ra,24(sp)
    80006838:	00813823          	sd	s0,16(sp)
    8000683c:	00913423          	sd	s1,8(sp)
    80006840:	02010413          	addi	s0,sp,32
    80006844:	00050493          	mv	s1,a0
    putc('\n');
    80006848:	00a00513          	li	a0,10
    8000684c:	ffffb097          	auipc	ra,0xffffb
    80006850:	0c8080e7          	jalr	200(ra) # 80001914 <_Z4putcc>
    printString("Buffer deleted!\n");
    80006854:	00003517          	auipc	a0,0x3
    80006858:	abc50513          	addi	a0,a0,-1348 # 80009310 <CONSOLE_STATUS+0x300>
    8000685c:	fffff097          	auipc	ra,0xfffff
    80006860:	e64080e7          	jalr	-412(ra) # 800056c0 <_Z11printStringPKc>
    while (getCnt() > 0) {
    80006864:	00048513          	mv	a0,s1
    80006868:	00000097          	auipc	ra,0x0
    8000686c:	f40080e7          	jalr	-192(ra) # 800067a8 <_ZN6Buffer6getCntEv>
    80006870:	02a05c63          	blez	a0,800068a8 <_ZN6BufferD1Ev+0x78>
        char ch = buffer[head];
    80006874:	0084b783          	ld	a5,8(s1)
    80006878:	0104a703          	lw	a4,16(s1)
    8000687c:	00271713          	slli	a4,a4,0x2
    80006880:	00e787b3          	add	a5,a5,a4
        putc(ch);
    80006884:	0007c503          	lbu	a0,0(a5)
    80006888:	ffffb097          	auipc	ra,0xffffb
    8000688c:	08c080e7          	jalr	140(ra) # 80001914 <_Z4putcc>
        head = (head + 1) % cap;
    80006890:	0104a783          	lw	a5,16(s1)
    80006894:	0017879b          	addiw	a5,a5,1
    80006898:	0004a703          	lw	a4,0(s1)
    8000689c:	02e7e7bb          	remw	a5,a5,a4
    800068a0:	00f4a823          	sw	a5,16(s1)
    while (getCnt() > 0) {
    800068a4:	fc1ff06f          	j	80006864 <_ZN6BufferD1Ev+0x34>
    putc('!');
    800068a8:	02100513          	li	a0,33
    800068ac:	ffffb097          	auipc	ra,0xffffb
    800068b0:	068080e7          	jalr	104(ra) # 80001914 <_Z4putcc>
    putc('\n');
    800068b4:	00a00513          	li	a0,10
    800068b8:	ffffb097          	auipc	ra,0xffffb
    800068bc:	05c080e7          	jalr	92(ra) # 80001914 <_Z4putcc>
    mem_free(buffer);
    800068c0:	0084b503          	ld	a0,8(s1)
    800068c4:	ffffb097          	auipc	ra,0xffffb
    800068c8:	d74080e7          	jalr	-652(ra) # 80001638 <_Z8mem_freePv>
    sem_close(itemAvailable);
    800068cc:	0204b503          	ld	a0,32(s1)
    800068d0:	ffffb097          	auipc	ra,0xffffb
    800068d4:	ee0080e7          	jalr	-288(ra) # 800017b0 <_Z9sem_closeP4_sem>
    sem_close(spaceAvailable);
    800068d8:	0184b503          	ld	a0,24(s1)
    800068dc:	ffffb097          	auipc	ra,0xffffb
    800068e0:	ed4080e7          	jalr	-300(ra) # 800017b0 <_Z9sem_closeP4_sem>
    sem_close(mutexTail);
    800068e4:	0304b503          	ld	a0,48(s1)
    800068e8:	ffffb097          	auipc	ra,0xffffb
    800068ec:	ec8080e7          	jalr	-312(ra) # 800017b0 <_Z9sem_closeP4_sem>
    sem_close(mutexHead);
    800068f0:	0284b503          	ld	a0,40(s1)
    800068f4:	ffffb097          	auipc	ra,0xffffb
    800068f8:	ebc080e7          	jalr	-324(ra) # 800017b0 <_Z9sem_closeP4_sem>
}
    800068fc:	01813083          	ld	ra,24(sp)
    80006900:	01013403          	ld	s0,16(sp)
    80006904:	00813483          	ld	s1,8(sp)
    80006908:	02010113          	addi	sp,sp,32
    8000690c:	00008067          	ret

0000000080006910 <start>:
    80006910:	ff010113          	addi	sp,sp,-16
    80006914:	00813423          	sd	s0,8(sp)
    80006918:	01010413          	addi	s0,sp,16
    8000691c:	300027f3          	csrr	a5,mstatus
    80006920:	ffffe737          	lui	a4,0xffffe
    80006924:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <end+0xffffffff7fff16af>
    80006928:	00e7f7b3          	and	a5,a5,a4
    8000692c:	00001737          	lui	a4,0x1
    80006930:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    80006934:	00e7e7b3          	or	a5,a5,a4
    80006938:	30079073          	csrw	mstatus,a5
    8000693c:	00000797          	auipc	a5,0x0
    80006940:	16078793          	addi	a5,a5,352 # 80006a9c <system_main>
    80006944:	34179073          	csrw	mepc,a5
    80006948:	00000793          	li	a5,0
    8000694c:	18079073          	csrw	satp,a5
    80006950:	000107b7          	lui	a5,0x10
    80006954:	fff78793          	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    80006958:	30279073          	csrw	medeleg,a5
    8000695c:	30379073          	csrw	mideleg,a5
    80006960:	104027f3          	csrr	a5,sie
    80006964:	2227e793          	ori	a5,a5,546
    80006968:	10479073          	csrw	sie,a5
    8000696c:	fff00793          	li	a5,-1
    80006970:	00a7d793          	srli	a5,a5,0xa
    80006974:	3b079073          	csrw	pmpaddr0,a5
    80006978:	00f00793          	li	a5,15
    8000697c:	3a079073          	csrw	pmpcfg0,a5
    80006980:	f14027f3          	csrr	a5,mhartid
    80006984:	0200c737          	lui	a4,0x200c
    80006988:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    8000698c:	0007869b          	sext.w	a3,a5
    80006990:	00269713          	slli	a4,a3,0x2
    80006994:	000f4637          	lui	a2,0xf4
    80006998:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    8000699c:	00d70733          	add	a4,a4,a3
    800069a0:	0037979b          	slliw	a5,a5,0x3
    800069a4:	020046b7          	lui	a3,0x2004
    800069a8:	00d787b3          	add	a5,a5,a3
    800069ac:	00c585b3          	add	a1,a1,a2
    800069b0:	00371693          	slli	a3,a4,0x3
    800069b4:	00005717          	auipc	a4,0x5
    800069b8:	53c70713          	addi	a4,a4,1340 # 8000bef0 <timer_scratch>
    800069bc:	00b7b023          	sd	a1,0(a5)
    800069c0:	00d70733          	add	a4,a4,a3
    800069c4:	00f73c23          	sd	a5,24(a4)
    800069c8:	02c73023          	sd	a2,32(a4)
    800069cc:	34071073          	csrw	mscratch,a4
    800069d0:	00000797          	auipc	a5,0x0
    800069d4:	6e078793          	addi	a5,a5,1760 # 800070b0 <timervec>
    800069d8:	30579073          	csrw	mtvec,a5
    800069dc:	300027f3          	csrr	a5,mstatus
    800069e0:	0087e793          	ori	a5,a5,8
    800069e4:	30079073          	csrw	mstatus,a5
    800069e8:	304027f3          	csrr	a5,mie
    800069ec:	0807e793          	ori	a5,a5,128
    800069f0:	30479073          	csrw	mie,a5
    800069f4:	f14027f3          	csrr	a5,mhartid
    800069f8:	0007879b          	sext.w	a5,a5
    800069fc:	00078213          	mv	tp,a5
    80006a00:	30200073          	mret
    80006a04:	00813403          	ld	s0,8(sp)
    80006a08:	01010113          	addi	sp,sp,16
    80006a0c:	00008067          	ret

0000000080006a10 <timerinit>:
    80006a10:	ff010113          	addi	sp,sp,-16
    80006a14:	00813423          	sd	s0,8(sp)
    80006a18:	01010413          	addi	s0,sp,16
    80006a1c:	f14027f3          	csrr	a5,mhartid
    80006a20:	0200c737          	lui	a4,0x200c
    80006a24:	ff873583          	ld	a1,-8(a4) # 200bff8 <_entry-0x7dff4008>
    80006a28:	0007869b          	sext.w	a3,a5
    80006a2c:	00269713          	slli	a4,a3,0x2
    80006a30:	000f4637          	lui	a2,0xf4
    80006a34:	24060613          	addi	a2,a2,576 # f4240 <_entry-0x7ff0bdc0>
    80006a38:	00d70733          	add	a4,a4,a3
    80006a3c:	0037979b          	slliw	a5,a5,0x3
    80006a40:	020046b7          	lui	a3,0x2004
    80006a44:	00d787b3          	add	a5,a5,a3
    80006a48:	00c585b3          	add	a1,a1,a2
    80006a4c:	00371693          	slli	a3,a4,0x3
    80006a50:	00005717          	auipc	a4,0x5
    80006a54:	4a070713          	addi	a4,a4,1184 # 8000bef0 <timer_scratch>
    80006a58:	00b7b023          	sd	a1,0(a5)
    80006a5c:	00d70733          	add	a4,a4,a3
    80006a60:	00f73c23          	sd	a5,24(a4)
    80006a64:	02c73023          	sd	a2,32(a4)
    80006a68:	34071073          	csrw	mscratch,a4
    80006a6c:	00000797          	auipc	a5,0x0
    80006a70:	64478793          	addi	a5,a5,1604 # 800070b0 <timervec>
    80006a74:	30579073          	csrw	mtvec,a5
    80006a78:	300027f3          	csrr	a5,mstatus
    80006a7c:	0087e793          	ori	a5,a5,8
    80006a80:	30079073          	csrw	mstatus,a5
    80006a84:	304027f3          	csrr	a5,mie
    80006a88:	0807e793          	ori	a5,a5,128
    80006a8c:	30479073          	csrw	mie,a5
    80006a90:	00813403          	ld	s0,8(sp)
    80006a94:	01010113          	addi	sp,sp,16
    80006a98:	00008067          	ret

0000000080006a9c <system_main>:
    80006a9c:	fe010113          	addi	sp,sp,-32
    80006aa0:	00813823          	sd	s0,16(sp)
    80006aa4:	00913423          	sd	s1,8(sp)
    80006aa8:	00113c23          	sd	ra,24(sp)
    80006aac:	02010413          	addi	s0,sp,32
    80006ab0:	00000097          	auipc	ra,0x0
    80006ab4:	0c4080e7          	jalr	196(ra) # 80006b74 <cpuid>
    80006ab8:	00005497          	auipc	s1,0x5
    80006abc:	0f848493          	addi	s1,s1,248 # 8000bbb0 <started>
    80006ac0:	02050263          	beqz	a0,80006ae4 <system_main+0x48>
    80006ac4:	0004a783          	lw	a5,0(s1)
    80006ac8:	0007879b          	sext.w	a5,a5
    80006acc:	fe078ce3          	beqz	a5,80006ac4 <system_main+0x28>
    80006ad0:	0ff0000f          	fence
    80006ad4:	00003517          	auipc	a0,0x3
    80006ad8:	b0c50513          	addi	a0,a0,-1268 # 800095e0 <CONSOLE_STATUS+0x5d0>
    80006adc:	00001097          	auipc	ra,0x1
    80006ae0:	a70080e7          	jalr	-1424(ra) # 8000754c <panic>
    80006ae4:	00001097          	auipc	ra,0x1
    80006ae8:	9c4080e7          	jalr	-1596(ra) # 800074a8 <consoleinit>
    80006aec:	00001097          	auipc	ra,0x1
    80006af0:	150080e7          	jalr	336(ra) # 80007c3c <printfinit>
    80006af4:	00003517          	auipc	a0,0x3
    80006af8:	97450513          	addi	a0,a0,-1676 # 80009468 <CONSOLE_STATUS+0x458>
    80006afc:	00001097          	auipc	ra,0x1
    80006b00:	aac080e7          	jalr	-1364(ra) # 800075a8 <__printf>
    80006b04:	00003517          	auipc	a0,0x3
    80006b08:	aac50513          	addi	a0,a0,-1364 # 800095b0 <CONSOLE_STATUS+0x5a0>
    80006b0c:	00001097          	auipc	ra,0x1
    80006b10:	a9c080e7          	jalr	-1380(ra) # 800075a8 <__printf>
    80006b14:	00003517          	auipc	a0,0x3
    80006b18:	95450513          	addi	a0,a0,-1708 # 80009468 <CONSOLE_STATUS+0x458>
    80006b1c:	00001097          	auipc	ra,0x1
    80006b20:	a8c080e7          	jalr	-1396(ra) # 800075a8 <__printf>
    80006b24:	00001097          	auipc	ra,0x1
    80006b28:	4a4080e7          	jalr	1188(ra) # 80007fc8 <kinit>
    80006b2c:	00000097          	auipc	ra,0x0
    80006b30:	148080e7          	jalr	328(ra) # 80006c74 <trapinit>
    80006b34:	00000097          	auipc	ra,0x0
    80006b38:	16c080e7          	jalr	364(ra) # 80006ca0 <trapinithart>
    80006b3c:	00000097          	auipc	ra,0x0
    80006b40:	5b4080e7          	jalr	1460(ra) # 800070f0 <plicinit>
    80006b44:	00000097          	auipc	ra,0x0
    80006b48:	5d4080e7          	jalr	1492(ra) # 80007118 <plicinithart>
    80006b4c:	00000097          	auipc	ra,0x0
    80006b50:	078080e7          	jalr	120(ra) # 80006bc4 <userinit>
    80006b54:	0ff0000f          	fence
    80006b58:	00100793          	li	a5,1
    80006b5c:	00003517          	auipc	a0,0x3
    80006b60:	a6c50513          	addi	a0,a0,-1428 # 800095c8 <CONSOLE_STATUS+0x5b8>
    80006b64:	00f4a023          	sw	a5,0(s1)
    80006b68:	00001097          	auipc	ra,0x1
    80006b6c:	a40080e7          	jalr	-1472(ra) # 800075a8 <__printf>
    80006b70:	0000006f          	j	80006b70 <system_main+0xd4>

0000000080006b74 <cpuid>:
    80006b74:	ff010113          	addi	sp,sp,-16
    80006b78:	00813423          	sd	s0,8(sp)
    80006b7c:	01010413          	addi	s0,sp,16
    80006b80:	00020513          	mv	a0,tp
    80006b84:	00813403          	ld	s0,8(sp)
    80006b88:	0005051b          	sext.w	a0,a0
    80006b8c:	01010113          	addi	sp,sp,16
    80006b90:	00008067          	ret

0000000080006b94 <mycpu>:
    80006b94:	ff010113          	addi	sp,sp,-16
    80006b98:	00813423          	sd	s0,8(sp)
    80006b9c:	01010413          	addi	s0,sp,16
    80006ba0:	00020793          	mv	a5,tp
    80006ba4:	00813403          	ld	s0,8(sp)
    80006ba8:	0007879b          	sext.w	a5,a5
    80006bac:	00779793          	slli	a5,a5,0x7
    80006bb0:	00006517          	auipc	a0,0x6
    80006bb4:	37050513          	addi	a0,a0,880 # 8000cf20 <cpus>
    80006bb8:	00f50533          	add	a0,a0,a5
    80006bbc:	01010113          	addi	sp,sp,16
    80006bc0:	00008067          	ret

0000000080006bc4 <userinit>:
    80006bc4:	ff010113          	addi	sp,sp,-16
    80006bc8:	00813423          	sd	s0,8(sp)
    80006bcc:	01010413          	addi	s0,sp,16
    80006bd0:	00813403          	ld	s0,8(sp)
    80006bd4:	01010113          	addi	sp,sp,16
    80006bd8:	ffffb317          	auipc	t1,0xffffb
    80006bdc:	2ac30067          	jr	684(t1) # 80001e84 <main>

0000000080006be0 <either_copyout>:
    80006be0:	ff010113          	addi	sp,sp,-16
    80006be4:	00813023          	sd	s0,0(sp)
    80006be8:	00113423          	sd	ra,8(sp)
    80006bec:	01010413          	addi	s0,sp,16
    80006bf0:	02051663          	bnez	a0,80006c1c <either_copyout+0x3c>
    80006bf4:	00058513          	mv	a0,a1
    80006bf8:	00060593          	mv	a1,a2
    80006bfc:	0006861b          	sext.w	a2,a3
    80006c00:	00002097          	auipc	ra,0x2
    80006c04:	c54080e7          	jalr	-940(ra) # 80008854 <__memmove>
    80006c08:	00813083          	ld	ra,8(sp)
    80006c0c:	00013403          	ld	s0,0(sp)
    80006c10:	00000513          	li	a0,0
    80006c14:	01010113          	addi	sp,sp,16
    80006c18:	00008067          	ret
    80006c1c:	00003517          	auipc	a0,0x3
    80006c20:	9ec50513          	addi	a0,a0,-1556 # 80009608 <CONSOLE_STATUS+0x5f8>
    80006c24:	00001097          	auipc	ra,0x1
    80006c28:	928080e7          	jalr	-1752(ra) # 8000754c <panic>

0000000080006c2c <either_copyin>:
    80006c2c:	ff010113          	addi	sp,sp,-16
    80006c30:	00813023          	sd	s0,0(sp)
    80006c34:	00113423          	sd	ra,8(sp)
    80006c38:	01010413          	addi	s0,sp,16
    80006c3c:	02059463          	bnez	a1,80006c64 <either_copyin+0x38>
    80006c40:	00060593          	mv	a1,a2
    80006c44:	0006861b          	sext.w	a2,a3
    80006c48:	00002097          	auipc	ra,0x2
    80006c4c:	c0c080e7          	jalr	-1012(ra) # 80008854 <__memmove>
    80006c50:	00813083          	ld	ra,8(sp)
    80006c54:	00013403          	ld	s0,0(sp)
    80006c58:	00000513          	li	a0,0
    80006c5c:	01010113          	addi	sp,sp,16
    80006c60:	00008067          	ret
    80006c64:	00003517          	auipc	a0,0x3
    80006c68:	9cc50513          	addi	a0,a0,-1588 # 80009630 <CONSOLE_STATUS+0x620>
    80006c6c:	00001097          	auipc	ra,0x1
    80006c70:	8e0080e7          	jalr	-1824(ra) # 8000754c <panic>

0000000080006c74 <trapinit>:
    80006c74:	ff010113          	addi	sp,sp,-16
    80006c78:	00813423          	sd	s0,8(sp)
    80006c7c:	01010413          	addi	s0,sp,16
    80006c80:	00813403          	ld	s0,8(sp)
    80006c84:	00003597          	auipc	a1,0x3
    80006c88:	9d458593          	addi	a1,a1,-1580 # 80009658 <CONSOLE_STATUS+0x648>
    80006c8c:	00006517          	auipc	a0,0x6
    80006c90:	31450513          	addi	a0,a0,788 # 8000cfa0 <tickslock>
    80006c94:	01010113          	addi	sp,sp,16
    80006c98:	00001317          	auipc	t1,0x1
    80006c9c:	5c030067          	jr	1472(t1) # 80008258 <initlock>

0000000080006ca0 <trapinithart>:
    80006ca0:	ff010113          	addi	sp,sp,-16
    80006ca4:	00813423          	sd	s0,8(sp)
    80006ca8:	01010413          	addi	s0,sp,16
    80006cac:	00000797          	auipc	a5,0x0
    80006cb0:	2f478793          	addi	a5,a5,756 # 80006fa0 <kernelvec>
    80006cb4:	10579073          	csrw	stvec,a5
    80006cb8:	00813403          	ld	s0,8(sp)
    80006cbc:	01010113          	addi	sp,sp,16
    80006cc0:	00008067          	ret

0000000080006cc4 <usertrap>:
    80006cc4:	ff010113          	addi	sp,sp,-16
    80006cc8:	00813423          	sd	s0,8(sp)
    80006ccc:	01010413          	addi	s0,sp,16
    80006cd0:	00813403          	ld	s0,8(sp)
    80006cd4:	01010113          	addi	sp,sp,16
    80006cd8:	00008067          	ret

0000000080006cdc <usertrapret>:
    80006cdc:	ff010113          	addi	sp,sp,-16
    80006ce0:	00813423          	sd	s0,8(sp)
    80006ce4:	01010413          	addi	s0,sp,16
    80006ce8:	00813403          	ld	s0,8(sp)
    80006cec:	01010113          	addi	sp,sp,16
    80006cf0:	00008067          	ret

0000000080006cf4 <kerneltrap>:
    80006cf4:	fe010113          	addi	sp,sp,-32
    80006cf8:	00813823          	sd	s0,16(sp)
    80006cfc:	00113c23          	sd	ra,24(sp)
    80006d00:	00913423          	sd	s1,8(sp)
    80006d04:	02010413          	addi	s0,sp,32
    80006d08:	142025f3          	csrr	a1,scause
    80006d0c:	100027f3          	csrr	a5,sstatus
    80006d10:	0027f793          	andi	a5,a5,2
    80006d14:	10079c63          	bnez	a5,80006e2c <kerneltrap+0x138>
    80006d18:	142027f3          	csrr	a5,scause
    80006d1c:	0207ce63          	bltz	a5,80006d58 <kerneltrap+0x64>
    80006d20:	00003517          	auipc	a0,0x3
    80006d24:	98050513          	addi	a0,a0,-1664 # 800096a0 <CONSOLE_STATUS+0x690>
    80006d28:	00001097          	auipc	ra,0x1
    80006d2c:	880080e7          	jalr	-1920(ra) # 800075a8 <__printf>
    80006d30:	141025f3          	csrr	a1,sepc
    80006d34:	14302673          	csrr	a2,stval
    80006d38:	00003517          	auipc	a0,0x3
    80006d3c:	97850513          	addi	a0,a0,-1672 # 800096b0 <CONSOLE_STATUS+0x6a0>
    80006d40:	00001097          	auipc	ra,0x1
    80006d44:	868080e7          	jalr	-1944(ra) # 800075a8 <__printf>
    80006d48:	00003517          	auipc	a0,0x3
    80006d4c:	98050513          	addi	a0,a0,-1664 # 800096c8 <CONSOLE_STATUS+0x6b8>
    80006d50:	00000097          	auipc	ra,0x0
    80006d54:	7fc080e7          	jalr	2044(ra) # 8000754c <panic>
    80006d58:	0ff7f713          	andi	a4,a5,255
    80006d5c:	00900693          	li	a3,9
    80006d60:	04d70063          	beq	a4,a3,80006da0 <kerneltrap+0xac>
    80006d64:	fff00713          	li	a4,-1
    80006d68:	03f71713          	slli	a4,a4,0x3f
    80006d6c:	00170713          	addi	a4,a4,1
    80006d70:	fae798e3          	bne	a5,a4,80006d20 <kerneltrap+0x2c>
    80006d74:	00000097          	auipc	ra,0x0
    80006d78:	e00080e7          	jalr	-512(ra) # 80006b74 <cpuid>
    80006d7c:	06050663          	beqz	a0,80006de8 <kerneltrap+0xf4>
    80006d80:	144027f3          	csrr	a5,sip
    80006d84:	ffd7f793          	andi	a5,a5,-3
    80006d88:	14479073          	csrw	sip,a5
    80006d8c:	01813083          	ld	ra,24(sp)
    80006d90:	01013403          	ld	s0,16(sp)
    80006d94:	00813483          	ld	s1,8(sp)
    80006d98:	02010113          	addi	sp,sp,32
    80006d9c:	00008067          	ret
    80006da0:	00000097          	auipc	ra,0x0
    80006da4:	3c4080e7          	jalr	964(ra) # 80007164 <plic_claim>
    80006da8:	00a00793          	li	a5,10
    80006dac:	00050493          	mv	s1,a0
    80006db0:	06f50863          	beq	a0,a5,80006e20 <kerneltrap+0x12c>
    80006db4:	fc050ce3          	beqz	a0,80006d8c <kerneltrap+0x98>
    80006db8:	00050593          	mv	a1,a0
    80006dbc:	00003517          	auipc	a0,0x3
    80006dc0:	8c450513          	addi	a0,a0,-1852 # 80009680 <CONSOLE_STATUS+0x670>
    80006dc4:	00000097          	auipc	ra,0x0
    80006dc8:	7e4080e7          	jalr	2020(ra) # 800075a8 <__printf>
    80006dcc:	01013403          	ld	s0,16(sp)
    80006dd0:	01813083          	ld	ra,24(sp)
    80006dd4:	00048513          	mv	a0,s1
    80006dd8:	00813483          	ld	s1,8(sp)
    80006ddc:	02010113          	addi	sp,sp,32
    80006de0:	00000317          	auipc	t1,0x0
    80006de4:	3bc30067          	jr	956(t1) # 8000719c <plic_complete>
    80006de8:	00006517          	auipc	a0,0x6
    80006dec:	1b850513          	addi	a0,a0,440 # 8000cfa0 <tickslock>
    80006df0:	00001097          	auipc	ra,0x1
    80006df4:	48c080e7          	jalr	1164(ra) # 8000827c <acquire>
    80006df8:	00005717          	auipc	a4,0x5
    80006dfc:	dbc70713          	addi	a4,a4,-580 # 8000bbb4 <ticks>
    80006e00:	00072783          	lw	a5,0(a4)
    80006e04:	00006517          	auipc	a0,0x6
    80006e08:	19c50513          	addi	a0,a0,412 # 8000cfa0 <tickslock>
    80006e0c:	0017879b          	addiw	a5,a5,1
    80006e10:	00f72023          	sw	a5,0(a4)
    80006e14:	00001097          	auipc	ra,0x1
    80006e18:	534080e7          	jalr	1332(ra) # 80008348 <release>
    80006e1c:	f65ff06f          	j	80006d80 <kerneltrap+0x8c>
    80006e20:	00001097          	auipc	ra,0x1
    80006e24:	090080e7          	jalr	144(ra) # 80007eb0 <uartintr>
    80006e28:	fa5ff06f          	j	80006dcc <kerneltrap+0xd8>
    80006e2c:	00003517          	auipc	a0,0x3
    80006e30:	83450513          	addi	a0,a0,-1996 # 80009660 <CONSOLE_STATUS+0x650>
    80006e34:	00000097          	auipc	ra,0x0
    80006e38:	718080e7          	jalr	1816(ra) # 8000754c <panic>

0000000080006e3c <clockintr>:
    80006e3c:	fe010113          	addi	sp,sp,-32
    80006e40:	00813823          	sd	s0,16(sp)
    80006e44:	00913423          	sd	s1,8(sp)
    80006e48:	00113c23          	sd	ra,24(sp)
    80006e4c:	02010413          	addi	s0,sp,32
    80006e50:	00006497          	auipc	s1,0x6
    80006e54:	15048493          	addi	s1,s1,336 # 8000cfa0 <tickslock>
    80006e58:	00048513          	mv	a0,s1
    80006e5c:	00001097          	auipc	ra,0x1
    80006e60:	420080e7          	jalr	1056(ra) # 8000827c <acquire>
    80006e64:	00005717          	auipc	a4,0x5
    80006e68:	d5070713          	addi	a4,a4,-688 # 8000bbb4 <ticks>
    80006e6c:	00072783          	lw	a5,0(a4)
    80006e70:	01013403          	ld	s0,16(sp)
    80006e74:	01813083          	ld	ra,24(sp)
    80006e78:	00048513          	mv	a0,s1
    80006e7c:	0017879b          	addiw	a5,a5,1
    80006e80:	00813483          	ld	s1,8(sp)
    80006e84:	00f72023          	sw	a5,0(a4)
    80006e88:	02010113          	addi	sp,sp,32
    80006e8c:	00001317          	auipc	t1,0x1
    80006e90:	4bc30067          	jr	1212(t1) # 80008348 <release>

0000000080006e94 <devintr>:
    80006e94:	142027f3          	csrr	a5,scause
    80006e98:	00000513          	li	a0,0
    80006e9c:	0007c463          	bltz	a5,80006ea4 <devintr+0x10>
    80006ea0:	00008067          	ret
    80006ea4:	fe010113          	addi	sp,sp,-32
    80006ea8:	00813823          	sd	s0,16(sp)
    80006eac:	00113c23          	sd	ra,24(sp)
    80006eb0:	00913423          	sd	s1,8(sp)
    80006eb4:	02010413          	addi	s0,sp,32
    80006eb8:	0ff7f713          	andi	a4,a5,255
    80006ebc:	00900693          	li	a3,9
    80006ec0:	04d70c63          	beq	a4,a3,80006f18 <devintr+0x84>
    80006ec4:	fff00713          	li	a4,-1
    80006ec8:	03f71713          	slli	a4,a4,0x3f
    80006ecc:	00170713          	addi	a4,a4,1
    80006ed0:	00e78c63          	beq	a5,a4,80006ee8 <devintr+0x54>
    80006ed4:	01813083          	ld	ra,24(sp)
    80006ed8:	01013403          	ld	s0,16(sp)
    80006edc:	00813483          	ld	s1,8(sp)
    80006ee0:	02010113          	addi	sp,sp,32
    80006ee4:	00008067          	ret
    80006ee8:	00000097          	auipc	ra,0x0
    80006eec:	c8c080e7          	jalr	-884(ra) # 80006b74 <cpuid>
    80006ef0:	06050663          	beqz	a0,80006f5c <devintr+0xc8>
    80006ef4:	144027f3          	csrr	a5,sip
    80006ef8:	ffd7f793          	andi	a5,a5,-3
    80006efc:	14479073          	csrw	sip,a5
    80006f00:	01813083          	ld	ra,24(sp)
    80006f04:	01013403          	ld	s0,16(sp)
    80006f08:	00813483          	ld	s1,8(sp)
    80006f0c:	00200513          	li	a0,2
    80006f10:	02010113          	addi	sp,sp,32
    80006f14:	00008067          	ret
    80006f18:	00000097          	auipc	ra,0x0
    80006f1c:	24c080e7          	jalr	588(ra) # 80007164 <plic_claim>
    80006f20:	00a00793          	li	a5,10
    80006f24:	00050493          	mv	s1,a0
    80006f28:	06f50663          	beq	a0,a5,80006f94 <devintr+0x100>
    80006f2c:	00100513          	li	a0,1
    80006f30:	fa0482e3          	beqz	s1,80006ed4 <devintr+0x40>
    80006f34:	00048593          	mv	a1,s1
    80006f38:	00002517          	auipc	a0,0x2
    80006f3c:	74850513          	addi	a0,a0,1864 # 80009680 <CONSOLE_STATUS+0x670>
    80006f40:	00000097          	auipc	ra,0x0
    80006f44:	668080e7          	jalr	1640(ra) # 800075a8 <__printf>
    80006f48:	00048513          	mv	a0,s1
    80006f4c:	00000097          	auipc	ra,0x0
    80006f50:	250080e7          	jalr	592(ra) # 8000719c <plic_complete>
    80006f54:	00100513          	li	a0,1
    80006f58:	f7dff06f          	j	80006ed4 <devintr+0x40>
    80006f5c:	00006517          	auipc	a0,0x6
    80006f60:	04450513          	addi	a0,a0,68 # 8000cfa0 <tickslock>
    80006f64:	00001097          	auipc	ra,0x1
    80006f68:	318080e7          	jalr	792(ra) # 8000827c <acquire>
    80006f6c:	00005717          	auipc	a4,0x5
    80006f70:	c4870713          	addi	a4,a4,-952 # 8000bbb4 <ticks>
    80006f74:	00072783          	lw	a5,0(a4)
    80006f78:	00006517          	auipc	a0,0x6
    80006f7c:	02850513          	addi	a0,a0,40 # 8000cfa0 <tickslock>
    80006f80:	0017879b          	addiw	a5,a5,1
    80006f84:	00f72023          	sw	a5,0(a4)
    80006f88:	00001097          	auipc	ra,0x1
    80006f8c:	3c0080e7          	jalr	960(ra) # 80008348 <release>
    80006f90:	f65ff06f          	j	80006ef4 <devintr+0x60>
    80006f94:	00001097          	auipc	ra,0x1
    80006f98:	f1c080e7          	jalr	-228(ra) # 80007eb0 <uartintr>
    80006f9c:	fadff06f          	j	80006f48 <devintr+0xb4>

0000000080006fa0 <kernelvec>:
    80006fa0:	f0010113          	addi	sp,sp,-256
    80006fa4:	00113023          	sd	ra,0(sp)
    80006fa8:	00213423          	sd	sp,8(sp)
    80006fac:	00313823          	sd	gp,16(sp)
    80006fb0:	00413c23          	sd	tp,24(sp)
    80006fb4:	02513023          	sd	t0,32(sp)
    80006fb8:	02613423          	sd	t1,40(sp)
    80006fbc:	02713823          	sd	t2,48(sp)
    80006fc0:	02813c23          	sd	s0,56(sp)
    80006fc4:	04913023          	sd	s1,64(sp)
    80006fc8:	04a13423          	sd	a0,72(sp)
    80006fcc:	04b13823          	sd	a1,80(sp)
    80006fd0:	04c13c23          	sd	a2,88(sp)
    80006fd4:	06d13023          	sd	a3,96(sp)
    80006fd8:	06e13423          	sd	a4,104(sp)
    80006fdc:	06f13823          	sd	a5,112(sp)
    80006fe0:	07013c23          	sd	a6,120(sp)
    80006fe4:	09113023          	sd	a7,128(sp)
    80006fe8:	09213423          	sd	s2,136(sp)
    80006fec:	09313823          	sd	s3,144(sp)
    80006ff0:	09413c23          	sd	s4,152(sp)
    80006ff4:	0b513023          	sd	s5,160(sp)
    80006ff8:	0b613423          	sd	s6,168(sp)
    80006ffc:	0b713823          	sd	s7,176(sp)
    80007000:	0b813c23          	sd	s8,184(sp)
    80007004:	0d913023          	sd	s9,192(sp)
    80007008:	0da13423          	sd	s10,200(sp)
    8000700c:	0db13823          	sd	s11,208(sp)
    80007010:	0dc13c23          	sd	t3,216(sp)
    80007014:	0fd13023          	sd	t4,224(sp)
    80007018:	0fe13423          	sd	t5,232(sp)
    8000701c:	0ff13823          	sd	t6,240(sp)
    80007020:	cd5ff0ef          	jal	ra,80006cf4 <kerneltrap>
    80007024:	00013083          	ld	ra,0(sp)
    80007028:	00813103          	ld	sp,8(sp)
    8000702c:	01013183          	ld	gp,16(sp)
    80007030:	02013283          	ld	t0,32(sp)
    80007034:	02813303          	ld	t1,40(sp)
    80007038:	03013383          	ld	t2,48(sp)
    8000703c:	03813403          	ld	s0,56(sp)
    80007040:	04013483          	ld	s1,64(sp)
    80007044:	04813503          	ld	a0,72(sp)
    80007048:	05013583          	ld	a1,80(sp)
    8000704c:	05813603          	ld	a2,88(sp)
    80007050:	06013683          	ld	a3,96(sp)
    80007054:	06813703          	ld	a4,104(sp)
    80007058:	07013783          	ld	a5,112(sp)
    8000705c:	07813803          	ld	a6,120(sp)
    80007060:	08013883          	ld	a7,128(sp)
    80007064:	08813903          	ld	s2,136(sp)
    80007068:	09013983          	ld	s3,144(sp)
    8000706c:	09813a03          	ld	s4,152(sp)
    80007070:	0a013a83          	ld	s5,160(sp)
    80007074:	0a813b03          	ld	s6,168(sp)
    80007078:	0b013b83          	ld	s7,176(sp)
    8000707c:	0b813c03          	ld	s8,184(sp)
    80007080:	0c013c83          	ld	s9,192(sp)
    80007084:	0c813d03          	ld	s10,200(sp)
    80007088:	0d013d83          	ld	s11,208(sp)
    8000708c:	0d813e03          	ld	t3,216(sp)
    80007090:	0e013e83          	ld	t4,224(sp)
    80007094:	0e813f03          	ld	t5,232(sp)
    80007098:	0f013f83          	ld	t6,240(sp)
    8000709c:	10010113          	addi	sp,sp,256
    800070a0:	10200073          	sret
    800070a4:	00000013          	nop
    800070a8:	00000013          	nop
    800070ac:	00000013          	nop

00000000800070b0 <timervec>:
    800070b0:	34051573          	csrrw	a0,mscratch,a0
    800070b4:	00b53023          	sd	a1,0(a0)
    800070b8:	00c53423          	sd	a2,8(a0)
    800070bc:	00d53823          	sd	a3,16(a0)
    800070c0:	01853583          	ld	a1,24(a0)
    800070c4:	02053603          	ld	a2,32(a0)
    800070c8:	0005b683          	ld	a3,0(a1)
    800070cc:	00c686b3          	add	a3,a3,a2
    800070d0:	00d5b023          	sd	a3,0(a1)
    800070d4:	00200593          	li	a1,2
    800070d8:	14459073          	csrw	sip,a1
    800070dc:	01053683          	ld	a3,16(a0)
    800070e0:	00853603          	ld	a2,8(a0)
    800070e4:	00053583          	ld	a1,0(a0)
    800070e8:	34051573          	csrrw	a0,mscratch,a0
    800070ec:	30200073          	mret

00000000800070f0 <plicinit>:
    800070f0:	ff010113          	addi	sp,sp,-16
    800070f4:	00813423          	sd	s0,8(sp)
    800070f8:	01010413          	addi	s0,sp,16
    800070fc:	00813403          	ld	s0,8(sp)
    80007100:	0c0007b7          	lui	a5,0xc000
    80007104:	00100713          	li	a4,1
    80007108:	02e7a423          	sw	a4,40(a5) # c000028 <_entry-0x73ffffd8>
    8000710c:	00e7a223          	sw	a4,4(a5)
    80007110:	01010113          	addi	sp,sp,16
    80007114:	00008067          	ret

0000000080007118 <plicinithart>:
    80007118:	ff010113          	addi	sp,sp,-16
    8000711c:	00813023          	sd	s0,0(sp)
    80007120:	00113423          	sd	ra,8(sp)
    80007124:	01010413          	addi	s0,sp,16
    80007128:	00000097          	auipc	ra,0x0
    8000712c:	a4c080e7          	jalr	-1460(ra) # 80006b74 <cpuid>
    80007130:	0085171b          	slliw	a4,a0,0x8
    80007134:	0c0027b7          	lui	a5,0xc002
    80007138:	00e787b3          	add	a5,a5,a4
    8000713c:	40200713          	li	a4,1026
    80007140:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>
    80007144:	00813083          	ld	ra,8(sp)
    80007148:	00013403          	ld	s0,0(sp)
    8000714c:	00d5151b          	slliw	a0,a0,0xd
    80007150:	0c2017b7          	lui	a5,0xc201
    80007154:	00a78533          	add	a0,a5,a0
    80007158:	00052023          	sw	zero,0(a0)
    8000715c:	01010113          	addi	sp,sp,16
    80007160:	00008067          	ret

0000000080007164 <plic_claim>:
    80007164:	ff010113          	addi	sp,sp,-16
    80007168:	00813023          	sd	s0,0(sp)
    8000716c:	00113423          	sd	ra,8(sp)
    80007170:	01010413          	addi	s0,sp,16
    80007174:	00000097          	auipc	ra,0x0
    80007178:	a00080e7          	jalr	-1536(ra) # 80006b74 <cpuid>
    8000717c:	00813083          	ld	ra,8(sp)
    80007180:	00013403          	ld	s0,0(sp)
    80007184:	00d5151b          	slliw	a0,a0,0xd
    80007188:	0c2017b7          	lui	a5,0xc201
    8000718c:	00a78533          	add	a0,a5,a0
    80007190:	00452503          	lw	a0,4(a0)
    80007194:	01010113          	addi	sp,sp,16
    80007198:	00008067          	ret

000000008000719c <plic_complete>:
    8000719c:	fe010113          	addi	sp,sp,-32
    800071a0:	00813823          	sd	s0,16(sp)
    800071a4:	00913423          	sd	s1,8(sp)
    800071a8:	00113c23          	sd	ra,24(sp)
    800071ac:	02010413          	addi	s0,sp,32
    800071b0:	00050493          	mv	s1,a0
    800071b4:	00000097          	auipc	ra,0x0
    800071b8:	9c0080e7          	jalr	-1600(ra) # 80006b74 <cpuid>
    800071bc:	01813083          	ld	ra,24(sp)
    800071c0:	01013403          	ld	s0,16(sp)
    800071c4:	00d5179b          	slliw	a5,a0,0xd
    800071c8:	0c201737          	lui	a4,0xc201
    800071cc:	00f707b3          	add	a5,a4,a5
    800071d0:	0097a223          	sw	s1,4(a5) # c201004 <_entry-0x73dfeffc>
    800071d4:	00813483          	ld	s1,8(sp)
    800071d8:	02010113          	addi	sp,sp,32
    800071dc:	00008067          	ret

00000000800071e0 <consolewrite>:
    800071e0:	fb010113          	addi	sp,sp,-80
    800071e4:	04813023          	sd	s0,64(sp)
    800071e8:	04113423          	sd	ra,72(sp)
    800071ec:	02913c23          	sd	s1,56(sp)
    800071f0:	03213823          	sd	s2,48(sp)
    800071f4:	03313423          	sd	s3,40(sp)
    800071f8:	03413023          	sd	s4,32(sp)
    800071fc:	01513c23          	sd	s5,24(sp)
    80007200:	05010413          	addi	s0,sp,80
    80007204:	06c05c63          	blez	a2,8000727c <consolewrite+0x9c>
    80007208:	00060993          	mv	s3,a2
    8000720c:	00050a13          	mv	s4,a0
    80007210:	00058493          	mv	s1,a1
    80007214:	00000913          	li	s2,0
    80007218:	fff00a93          	li	s5,-1
    8000721c:	01c0006f          	j	80007238 <consolewrite+0x58>
    80007220:	fbf44503          	lbu	a0,-65(s0)
    80007224:	0019091b          	addiw	s2,s2,1
    80007228:	00148493          	addi	s1,s1,1
    8000722c:	00001097          	auipc	ra,0x1
    80007230:	a9c080e7          	jalr	-1380(ra) # 80007cc8 <uartputc>
    80007234:	03298063          	beq	s3,s2,80007254 <consolewrite+0x74>
    80007238:	00048613          	mv	a2,s1
    8000723c:	00100693          	li	a3,1
    80007240:	000a0593          	mv	a1,s4
    80007244:	fbf40513          	addi	a0,s0,-65
    80007248:	00000097          	auipc	ra,0x0
    8000724c:	9e4080e7          	jalr	-1564(ra) # 80006c2c <either_copyin>
    80007250:	fd5518e3          	bne	a0,s5,80007220 <consolewrite+0x40>
    80007254:	04813083          	ld	ra,72(sp)
    80007258:	04013403          	ld	s0,64(sp)
    8000725c:	03813483          	ld	s1,56(sp)
    80007260:	02813983          	ld	s3,40(sp)
    80007264:	02013a03          	ld	s4,32(sp)
    80007268:	01813a83          	ld	s5,24(sp)
    8000726c:	00090513          	mv	a0,s2
    80007270:	03013903          	ld	s2,48(sp)
    80007274:	05010113          	addi	sp,sp,80
    80007278:	00008067          	ret
    8000727c:	00000913          	li	s2,0
    80007280:	fd5ff06f          	j	80007254 <consolewrite+0x74>

0000000080007284 <consoleread>:
    80007284:	f9010113          	addi	sp,sp,-112
    80007288:	06813023          	sd	s0,96(sp)
    8000728c:	04913c23          	sd	s1,88(sp)
    80007290:	05213823          	sd	s2,80(sp)
    80007294:	05313423          	sd	s3,72(sp)
    80007298:	05413023          	sd	s4,64(sp)
    8000729c:	03513c23          	sd	s5,56(sp)
    800072a0:	03613823          	sd	s6,48(sp)
    800072a4:	03713423          	sd	s7,40(sp)
    800072a8:	03813023          	sd	s8,32(sp)
    800072ac:	06113423          	sd	ra,104(sp)
    800072b0:	01913c23          	sd	s9,24(sp)
    800072b4:	07010413          	addi	s0,sp,112
    800072b8:	00060b93          	mv	s7,a2
    800072bc:	00050913          	mv	s2,a0
    800072c0:	00058c13          	mv	s8,a1
    800072c4:	00060b1b          	sext.w	s6,a2
    800072c8:	00006497          	auipc	s1,0x6
    800072cc:	d0048493          	addi	s1,s1,-768 # 8000cfc8 <cons>
    800072d0:	00400993          	li	s3,4
    800072d4:	fff00a13          	li	s4,-1
    800072d8:	00a00a93          	li	s5,10
    800072dc:	05705e63          	blez	s7,80007338 <consoleread+0xb4>
    800072e0:	09c4a703          	lw	a4,156(s1)
    800072e4:	0984a783          	lw	a5,152(s1)
    800072e8:	0007071b          	sext.w	a4,a4
    800072ec:	08e78463          	beq	a5,a4,80007374 <consoleread+0xf0>
    800072f0:	07f7f713          	andi	a4,a5,127
    800072f4:	00e48733          	add	a4,s1,a4
    800072f8:	01874703          	lbu	a4,24(a4) # c201018 <_entry-0x73dfefe8>
    800072fc:	0017869b          	addiw	a3,a5,1
    80007300:	08d4ac23          	sw	a3,152(s1)
    80007304:	00070c9b          	sext.w	s9,a4
    80007308:	0b370663          	beq	a4,s3,800073b4 <consoleread+0x130>
    8000730c:	00100693          	li	a3,1
    80007310:	f9f40613          	addi	a2,s0,-97
    80007314:	000c0593          	mv	a1,s8
    80007318:	00090513          	mv	a0,s2
    8000731c:	f8e40fa3          	sb	a4,-97(s0)
    80007320:	00000097          	auipc	ra,0x0
    80007324:	8c0080e7          	jalr	-1856(ra) # 80006be0 <either_copyout>
    80007328:	01450863          	beq	a0,s4,80007338 <consoleread+0xb4>
    8000732c:	001c0c13          	addi	s8,s8,1
    80007330:	fffb8b9b          	addiw	s7,s7,-1
    80007334:	fb5c94e3          	bne	s9,s5,800072dc <consoleread+0x58>
    80007338:	000b851b          	sext.w	a0,s7
    8000733c:	06813083          	ld	ra,104(sp)
    80007340:	06013403          	ld	s0,96(sp)
    80007344:	05813483          	ld	s1,88(sp)
    80007348:	05013903          	ld	s2,80(sp)
    8000734c:	04813983          	ld	s3,72(sp)
    80007350:	04013a03          	ld	s4,64(sp)
    80007354:	03813a83          	ld	s5,56(sp)
    80007358:	02813b83          	ld	s7,40(sp)
    8000735c:	02013c03          	ld	s8,32(sp)
    80007360:	01813c83          	ld	s9,24(sp)
    80007364:	40ab053b          	subw	a0,s6,a0
    80007368:	03013b03          	ld	s6,48(sp)
    8000736c:	07010113          	addi	sp,sp,112
    80007370:	00008067          	ret
    80007374:	00001097          	auipc	ra,0x1
    80007378:	1d8080e7          	jalr	472(ra) # 8000854c <push_on>
    8000737c:	0984a703          	lw	a4,152(s1)
    80007380:	09c4a783          	lw	a5,156(s1)
    80007384:	0007879b          	sext.w	a5,a5
    80007388:	fef70ce3          	beq	a4,a5,80007380 <consoleread+0xfc>
    8000738c:	00001097          	auipc	ra,0x1
    80007390:	234080e7          	jalr	564(ra) # 800085c0 <pop_on>
    80007394:	0984a783          	lw	a5,152(s1)
    80007398:	07f7f713          	andi	a4,a5,127
    8000739c:	00e48733          	add	a4,s1,a4
    800073a0:	01874703          	lbu	a4,24(a4)
    800073a4:	0017869b          	addiw	a3,a5,1
    800073a8:	08d4ac23          	sw	a3,152(s1)
    800073ac:	00070c9b          	sext.w	s9,a4
    800073b0:	f5371ee3          	bne	a4,s3,8000730c <consoleread+0x88>
    800073b4:	000b851b          	sext.w	a0,s7
    800073b8:	f96bf2e3          	bgeu	s7,s6,8000733c <consoleread+0xb8>
    800073bc:	08f4ac23          	sw	a5,152(s1)
    800073c0:	f7dff06f          	j	8000733c <consoleread+0xb8>

00000000800073c4 <consputc>:
    800073c4:	10000793          	li	a5,256
    800073c8:	00f50663          	beq	a0,a5,800073d4 <consputc+0x10>
    800073cc:	00001317          	auipc	t1,0x1
    800073d0:	9f430067          	jr	-1548(t1) # 80007dc0 <uartputc_sync>
    800073d4:	ff010113          	addi	sp,sp,-16
    800073d8:	00113423          	sd	ra,8(sp)
    800073dc:	00813023          	sd	s0,0(sp)
    800073e0:	01010413          	addi	s0,sp,16
    800073e4:	00800513          	li	a0,8
    800073e8:	00001097          	auipc	ra,0x1
    800073ec:	9d8080e7          	jalr	-1576(ra) # 80007dc0 <uartputc_sync>
    800073f0:	02000513          	li	a0,32
    800073f4:	00001097          	auipc	ra,0x1
    800073f8:	9cc080e7          	jalr	-1588(ra) # 80007dc0 <uartputc_sync>
    800073fc:	00013403          	ld	s0,0(sp)
    80007400:	00813083          	ld	ra,8(sp)
    80007404:	00800513          	li	a0,8
    80007408:	01010113          	addi	sp,sp,16
    8000740c:	00001317          	auipc	t1,0x1
    80007410:	9b430067          	jr	-1612(t1) # 80007dc0 <uartputc_sync>

0000000080007414 <consoleintr>:
    80007414:	fe010113          	addi	sp,sp,-32
    80007418:	00813823          	sd	s0,16(sp)
    8000741c:	00913423          	sd	s1,8(sp)
    80007420:	01213023          	sd	s2,0(sp)
    80007424:	00113c23          	sd	ra,24(sp)
    80007428:	02010413          	addi	s0,sp,32
    8000742c:	00006917          	auipc	s2,0x6
    80007430:	b9c90913          	addi	s2,s2,-1124 # 8000cfc8 <cons>
    80007434:	00050493          	mv	s1,a0
    80007438:	00090513          	mv	a0,s2
    8000743c:	00001097          	auipc	ra,0x1
    80007440:	e40080e7          	jalr	-448(ra) # 8000827c <acquire>
    80007444:	02048c63          	beqz	s1,8000747c <consoleintr+0x68>
    80007448:	0a092783          	lw	a5,160(s2)
    8000744c:	09892703          	lw	a4,152(s2)
    80007450:	07f00693          	li	a3,127
    80007454:	40e7873b          	subw	a4,a5,a4
    80007458:	02e6e263          	bltu	a3,a4,8000747c <consoleintr+0x68>
    8000745c:	00d00713          	li	a4,13
    80007460:	04e48063          	beq	s1,a4,800074a0 <consoleintr+0x8c>
    80007464:	07f7f713          	andi	a4,a5,127
    80007468:	00e90733          	add	a4,s2,a4
    8000746c:	0017879b          	addiw	a5,a5,1
    80007470:	0af92023          	sw	a5,160(s2)
    80007474:	00970c23          	sb	s1,24(a4)
    80007478:	08f92e23          	sw	a5,156(s2)
    8000747c:	01013403          	ld	s0,16(sp)
    80007480:	01813083          	ld	ra,24(sp)
    80007484:	00813483          	ld	s1,8(sp)
    80007488:	00013903          	ld	s2,0(sp)
    8000748c:	00006517          	auipc	a0,0x6
    80007490:	b3c50513          	addi	a0,a0,-1220 # 8000cfc8 <cons>
    80007494:	02010113          	addi	sp,sp,32
    80007498:	00001317          	auipc	t1,0x1
    8000749c:	eb030067          	jr	-336(t1) # 80008348 <release>
    800074a0:	00a00493          	li	s1,10
    800074a4:	fc1ff06f          	j	80007464 <consoleintr+0x50>

00000000800074a8 <consoleinit>:
    800074a8:	fe010113          	addi	sp,sp,-32
    800074ac:	00113c23          	sd	ra,24(sp)
    800074b0:	00813823          	sd	s0,16(sp)
    800074b4:	00913423          	sd	s1,8(sp)
    800074b8:	02010413          	addi	s0,sp,32
    800074bc:	00006497          	auipc	s1,0x6
    800074c0:	b0c48493          	addi	s1,s1,-1268 # 8000cfc8 <cons>
    800074c4:	00048513          	mv	a0,s1
    800074c8:	00002597          	auipc	a1,0x2
    800074cc:	21058593          	addi	a1,a1,528 # 800096d8 <CONSOLE_STATUS+0x6c8>
    800074d0:	00001097          	auipc	ra,0x1
    800074d4:	d88080e7          	jalr	-632(ra) # 80008258 <initlock>
    800074d8:	00000097          	auipc	ra,0x0
    800074dc:	7ac080e7          	jalr	1964(ra) # 80007c84 <uartinit>
    800074e0:	01813083          	ld	ra,24(sp)
    800074e4:	01013403          	ld	s0,16(sp)
    800074e8:	00000797          	auipc	a5,0x0
    800074ec:	d9c78793          	addi	a5,a5,-612 # 80007284 <consoleread>
    800074f0:	0af4bc23          	sd	a5,184(s1)
    800074f4:	00000797          	auipc	a5,0x0
    800074f8:	cec78793          	addi	a5,a5,-788 # 800071e0 <consolewrite>
    800074fc:	0cf4b023          	sd	a5,192(s1)
    80007500:	00813483          	ld	s1,8(sp)
    80007504:	02010113          	addi	sp,sp,32
    80007508:	00008067          	ret

000000008000750c <console_read>:
    8000750c:	ff010113          	addi	sp,sp,-16
    80007510:	00813423          	sd	s0,8(sp)
    80007514:	01010413          	addi	s0,sp,16
    80007518:	00813403          	ld	s0,8(sp)
    8000751c:	00006317          	auipc	t1,0x6
    80007520:	b6433303          	ld	t1,-1180(t1) # 8000d080 <devsw+0x10>
    80007524:	01010113          	addi	sp,sp,16
    80007528:	00030067          	jr	t1

000000008000752c <console_write>:
    8000752c:	ff010113          	addi	sp,sp,-16
    80007530:	00813423          	sd	s0,8(sp)
    80007534:	01010413          	addi	s0,sp,16
    80007538:	00813403          	ld	s0,8(sp)
    8000753c:	00006317          	auipc	t1,0x6
    80007540:	b4c33303          	ld	t1,-1204(t1) # 8000d088 <devsw+0x18>
    80007544:	01010113          	addi	sp,sp,16
    80007548:	00030067          	jr	t1

000000008000754c <panic>:
    8000754c:	fe010113          	addi	sp,sp,-32
    80007550:	00113c23          	sd	ra,24(sp)
    80007554:	00813823          	sd	s0,16(sp)
    80007558:	00913423          	sd	s1,8(sp)
    8000755c:	02010413          	addi	s0,sp,32
    80007560:	00050493          	mv	s1,a0
    80007564:	00002517          	auipc	a0,0x2
    80007568:	17c50513          	addi	a0,a0,380 # 800096e0 <CONSOLE_STATUS+0x6d0>
    8000756c:	00006797          	auipc	a5,0x6
    80007570:	ba07ae23          	sw	zero,-1092(a5) # 8000d128 <pr+0x18>
    80007574:	00000097          	auipc	ra,0x0
    80007578:	034080e7          	jalr	52(ra) # 800075a8 <__printf>
    8000757c:	00048513          	mv	a0,s1
    80007580:	00000097          	auipc	ra,0x0
    80007584:	028080e7          	jalr	40(ra) # 800075a8 <__printf>
    80007588:	00002517          	auipc	a0,0x2
    8000758c:	ee050513          	addi	a0,a0,-288 # 80009468 <CONSOLE_STATUS+0x458>
    80007590:	00000097          	auipc	ra,0x0
    80007594:	018080e7          	jalr	24(ra) # 800075a8 <__printf>
    80007598:	00100793          	li	a5,1
    8000759c:	00004717          	auipc	a4,0x4
    800075a0:	60f72e23          	sw	a5,1564(a4) # 8000bbb8 <panicked>
    800075a4:	0000006f          	j	800075a4 <panic+0x58>

00000000800075a8 <__printf>:
    800075a8:	f3010113          	addi	sp,sp,-208
    800075ac:	08813023          	sd	s0,128(sp)
    800075b0:	07313423          	sd	s3,104(sp)
    800075b4:	09010413          	addi	s0,sp,144
    800075b8:	05813023          	sd	s8,64(sp)
    800075bc:	08113423          	sd	ra,136(sp)
    800075c0:	06913c23          	sd	s1,120(sp)
    800075c4:	07213823          	sd	s2,112(sp)
    800075c8:	07413023          	sd	s4,96(sp)
    800075cc:	05513c23          	sd	s5,88(sp)
    800075d0:	05613823          	sd	s6,80(sp)
    800075d4:	05713423          	sd	s7,72(sp)
    800075d8:	03913c23          	sd	s9,56(sp)
    800075dc:	03a13823          	sd	s10,48(sp)
    800075e0:	03b13423          	sd	s11,40(sp)
    800075e4:	00006317          	auipc	t1,0x6
    800075e8:	b2c30313          	addi	t1,t1,-1236 # 8000d110 <pr>
    800075ec:	01832c03          	lw	s8,24(t1)
    800075f0:	00b43423          	sd	a1,8(s0)
    800075f4:	00c43823          	sd	a2,16(s0)
    800075f8:	00d43c23          	sd	a3,24(s0)
    800075fc:	02e43023          	sd	a4,32(s0)
    80007600:	02f43423          	sd	a5,40(s0)
    80007604:	03043823          	sd	a6,48(s0)
    80007608:	03143c23          	sd	a7,56(s0)
    8000760c:	00050993          	mv	s3,a0
    80007610:	4a0c1663          	bnez	s8,80007abc <__printf+0x514>
    80007614:	60098c63          	beqz	s3,80007c2c <__printf+0x684>
    80007618:	0009c503          	lbu	a0,0(s3)
    8000761c:	00840793          	addi	a5,s0,8
    80007620:	f6f43c23          	sd	a5,-136(s0)
    80007624:	00000493          	li	s1,0
    80007628:	22050063          	beqz	a0,80007848 <__printf+0x2a0>
    8000762c:	00002a37          	lui	s4,0x2
    80007630:	00018ab7          	lui	s5,0x18
    80007634:	000f4b37          	lui	s6,0xf4
    80007638:	00989bb7          	lui	s7,0x989
    8000763c:	70fa0a13          	addi	s4,s4,1807 # 270f <_entry-0x7fffd8f1>
    80007640:	69fa8a93          	addi	s5,s5,1695 # 1869f <_entry-0x7ffe7961>
    80007644:	23fb0b13          	addi	s6,s6,575 # f423f <_entry-0x7ff0bdc1>
    80007648:	67fb8b93          	addi	s7,s7,1663 # 98967f <_entry-0x7f676981>
    8000764c:	00148c9b          	addiw	s9,s1,1
    80007650:	02500793          	li	a5,37
    80007654:	01998933          	add	s2,s3,s9
    80007658:	38f51263          	bne	a0,a5,800079dc <__printf+0x434>
    8000765c:	00094783          	lbu	a5,0(s2)
    80007660:	00078c9b          	sext.w	s9,a5
    80007664:	1e078263          	beqz	a5,80007848 <__printf+0x2a0>
    80007668:	0024849b          	addiw	s1,s1,2
    8000766c:	07000713          	li	a4,112
    80007670:	00998933          	add	s2,s3,s1
    80007674:	38e78a63          	beq	a5,a4,80007a08 <__printf+0x460>
    80007678:	20f76863          	bltu	a4,a5,80007888 <__printf+0x2e0>
    8000767c:	42a78863          	beq	a5,a0,80007aac <__printf+0x504>
    80007680:	06400713          	li	a4,100
    80007684:	40e79663          	bne	a5,a4,80007a90 <__printf+0x4e8>
    80007688:	f7843783          	ld	a5,-136(s0)
    8000768c:	0007a603          	lw	a2,0(a5)
    80007690:	00878793          	addi	a5,a5,8
    80007694:	f6f43c23          	sd	a5,-136(s0)
    80007698:	42064a63          	bltz	a2,80007acc <__printf+0x524>
    8000769c:	00a00713          	li	a4,10
    800076a0:	02e677bb          	remuw	a5,a2,a4
    800076a4:	00002d97          	auipc	s11,0x2
    800076a8:	064d8d93          	addi	s11,s11,100 # 80009708 <digits>
    800076ac:	00900593          	li	a1,9
    800076b0:	0006051b          	sext.w	a0,a2
    800076b4:	00000c93          	li	s9,0
    800076b8:	02079793          	slli	a5,a5,0x20
    800076bc:	0207d793          	srli	a5,a5,0x20
    800076c0:	00fd87b3          	add	a5,s11,a5
    800076c4:	0007c783          	lbu	a5,0(a5)
    800076c8:	02e656bb          	divuw	a3,a2,a4
    800076cc:	f8f40023          	sb	a5,-128(s0)
    800076d0:	14c5d863          	bge	a1,a2,80007820 <__printf+0x278>
    800076d4:	06300593          	li	a1,99
    800076d8:	00100c93          	li	s9,1
    800076dc:	02e6f7bb          	remuw	a5,a3,a4
    800076e0:	02079793          	slli	a5,a5,0x20
    800076e4:	0207d793          	srli	a5,a5,0x20
    800076e8:	00fd87b3          	add	a5,s11,a5
    800076ec:	0007c783          	lbu	a5,0(a5)
    800076f0:	02e6d73b          	divuw	a4,a3,a4
    800076f4:	f8f400a3          	sb	a5,-127(s0)
    800076f8:	12a5f463          	bgeu	a1,a0,80007820 <__printf+0x278>
    800076fc:	00a00693          	li	a3,10
    80007700:	00900593          	li	a1,9
    80007704:	02d777bb          	remuw	a5,a4,a3
    80007708:	02079793          	slli	a5,a5,0x20
    8000770c:	0207d793          	srli	a5,a5,0x20
    80007710:	00fd87b3          	add	a5,s11,a5
    80007714:	0007c503          	lbu	a0,0(a5)
    80007718:	02d757bb          	divuw	a5,a4,a3
    8000771c:	f8a40123          	sb	a0,-126(s0)
    80007720:	48e5f263          	bgeu	a1,a4,80007ba4 <__printf+0x5fc>
    80007724:	06300513          	li	a0,99
    80007728:	02d7f5bb          	remuw	a1,a5,a3
    8000772c:	02059593          	slli	a1,a1,0x20
    80007730:	0205d593          	srli	a1,a1,0x20
    80007734:	00bd85b3          	add	a1,s11,a1
    80007738:	0005c583          	lbu	a1,0(a1)
    8000773c:	02d7d7bb          	divuw	a5,a5,a3
    80007740:	f8b401a3          	sb	a1,-125(s0)
    80007744:	48e57263          	bgeu	a0,a4,80007bc8 <__printf+0x620>
    80007748:	3e700513          	li	a0,999
    8000774c:	02d7f5bb          	remuw	a1,a5,a3
    80007750:	02059593          	slli	a1,a1,0x20
    80007754:	0205d593          	srli	a1,a1,0x20
    80007758:	00bd85b3          	add	a1,s11,a1
    8000775c:	0005c583          	lbu	a1,0(a1)
    80007760:	02d7d7bb          	divuw	a5,a5,a3
    80007764:	f8b40223          	sb	a1,-124(s0)
    80007768:	46e57663          	bgeu	a0,a4,80007bd4 <__printf+0x62c>
    8000776c:	02d7f5bb          	remuw	a1,a5,a3
    80007770:	02059593          	slli	a1,a1,0x20
    80007774:	0205d593          	srli	a1,a1,0x20
    80007778:	00bd85b3          	add	a1,s11,a1
    8000777c:	0005c583          	lbu	a1,0(a1)
    80007780:	02d7d7bb          	divuw	a5,a5,a3
    80007784:	f8b402a3          	sb	a1,-123(s0)
    80007788:	46ea7863          	bgeu	s4,a4,80007bf8 <__printf+0x650>
    8000778c:	02d7f5bb          	remuw	a1,a5,a3
    80007790:	02059593          	slli	a1,a1,0x20
    80007794:	0205d593          	srli	a1,a1,0x20
    80007798:	00bd85b3          	add	a1,s11,a1
    8000779c:	0005c583          	lbu	a1,0(a1)
    800077a0:	02d7d7bb          	divuw	a5,a5,a3
    800077a4:	f8b40323          	sb	a1,-122(s0)
    800077a8:	3eeaf863          	bgeu	s5,a4,80007b98 <__printf+0x5f0>
    800077ac:	02d7f5bb          	remuw	a1,a5,a3
    800077b0:	02059593          	slli	a1,a1,0x20
    800077b4:	0205d593          	srli	a1,a1,0x20
    800077b8:	00bd85b3          	add	a1,s11,a1
    800077bc:	0005c583          	lbu	a1,0(a1)
    800077c0:	02d7d7bb          	divuw	a5,a5,a3
    800077c4:	f8b403a3          	sb	a1,-121(s0)
    800077c8:	42eb7e63          	bgeu	s6,a4,80007c04 <__printf+0x65c>
    800077cc:	02d7f5bb          	remuw	a1,a5,a3
    800077d0:	02059593          	slli	a1,a1,0x20
    800077d4:	0205d593          	srli	a1,a1,0x20
    800077d8:	00bd85b3          	add	a1,s11,a1
    800077dc:	0005c583          	lbu	a1,0(a1)
    800077e0:	02d7d7bb          	divuw	a5,a5,a3
    800077e4:	f8b40423          	sb	a1,-120(s0)
    800077e8:	42ebfc63          	bgeu	s7,a4,80007c20 <__printf+0x678>
    800077ec:	02079793          	slli	a5,a5,0x20
    800077f0:	0207d793          	srli	a5,a5,0x20
    800077f4:	00fd8db3          	add	s11,s11,a5
    800077f8:	000dc703          	lbu	a4,0(s11)
    800077fc:	00a00793          	li	a5,10
    80007800:	00900c93          	li	s9,9
    80007804:	f8e404a3          	sb	a4,-119(s0)
    80007808:	00065c63          	bgez	a2,80007820 <__printf+0x278>
    8000780c:	f9040713          	addi	a4,s0,-112
    80007810:	00f70733          	add	a4,a4,a5
    80007814:	02d00693          	li	a3,45
    80007818:	fed70823          	sb	a3,-16(a4)
    8000781c:	00078c93          	mv	s9,a5
    80007820:	f8040793          	addi	a5,s0,-128
    80007824:	01978cb3          	add	s9,a5,s9
    80007828:	f7f40d13          	addi	s10,s0,-129
    8000782c:	000cc503          	lbu	a0,0(s9)
    80007830:	fffc8c93          	addi	s9,s9,-1
    80007834:	00000097          	auipc	ra,0x0
    80007838:	b90080e7          	jalr	-1136(ra) # 800073c4 <consputc>
    8000783c:	ffac98e3          	bne	s9,s10,8000782c <__printf+0x284>
    80007840:	00094503          	lbu	a0,0(s2)
    80007844:	e00514e3          	bnez	a0,8000764c <__printf+0xa4>
    80007848:	1a0c1663          	bnez	s8,800079f4 <__printf+0x44c>
    8000784c:	08813083          	ld	ra,136(sp)
    80007850:	08013403          	ld	s0,128(sp)
    80007854:	07813483          	ld	s1,120(sp)
    80007858:	07013903          	ld	s2,112(sp)
    8000785c:	06813983          	ld	s3,104(sp)
    80007860:	06013a03          	ld	s4,96(sp)
    80007864:	05813a83          	ld	s5,88(sp)
    80007868:	05013b03          	ld	s6,80(sp)
    8000786c:	04813b83          	ld	s7,72(sp)
    80007870:	04013c03          	ld	s8,64(sp)
    80007874:	03813c83          	ld	s9,56(sp)
    80007878:	03013d03          	ld	s10,48(sp)
    8000787c:	02813d83          	ld	s11,40(sp)
    80007880:	0d010113          	addi	sp,sp,208
    80007884:	00008067          	ret
    80007888:	07300713          	li	a4,115
    8000788c:	1ce78a63          	beq	a5,a4,80007a60 <__printf+0x4b8>
    80007890:	07800713          	li	a4,120
    80007894:	1ee79e63          	bne	a5,a4,80007a90 <__printf+0x4e8>
    80007898:	f7843783          	ld	a5,-136(s0)
    8000789c:	0007a703          	lw	a4,0(a5)
    800078a0:	00878793          	addi	a5,a5,8
    800078a4:	f6f43c23          	sd	a5,-136(s0)
    800078a8:	28074263          	bltz	a4,80007b2c <__printf+0x584>
    800078ac:	00002d97          	auipc	s11,0x2
    800078b0:	e5cd8d93          	addi	s11,s11,-420 # 80009708 <digits>
    800078b4:	00f77793          	andi	a5,a4,15
    800078b8:	00fd87b3          	add	a5,s11,a5
    800078bc:	0007c683          	lbu	a3,0(a5)
    800078c0:	00f00613          	li	a2,15
    800078c4:	0007079b          	sext.w	a5,a4
    800078c8:	f8d40023          	sb	a3,-128(s0)
    800078cc:	0047559b          	srliw	a1,a4,0x4
    800078d0:	0047569b          	srliw	a3,a4,0x4
    800078d4:	00000c93          	li	s9,0
    800078d8:	0ee65063          	bge	a2,a4,800079b8 <__printf+0x410>
    800078dc:	00f6f693          	andi	a3,a3,15
    800078e0:	00dd86b3          	add	a3,s11,a3
    800078e4:	0006c683          	lbu	a3,0(a3) # 2004000 <_entry-0x7dffc000>
    800078e8:	0087d79b          	srliw	a5,a5,0x8
    800078ec:	00100c93          	li	s9,1
    800078f0:	f8d400a3          	sb	a3,-127(s0)
    800078f4:	0cb67263          	bgeu	a2,a1,800079b8 <__printf+0x410>
    800078f8:	00f7f693          	andi	a3,a5,15
    800078fc:	00dd86b3          	add	a3,s11,a3
    80007900:	0006c583          	lbu	a1,0(a3)
    80007904:	00f00613          	li	a2,15
    80007908:	0047d69b          	srliw	a3,a5,0x4
    8000790c:	f8b40123          	sb	a1,-126(s0)
    80007910:	0047d593          	srli	a1,a5,0x4
    80007914:	28f67e63          	bgeu	a2,a5,80007bb0 <__printf+0x608>
    80007918:	00f6f693          	andi	a3,a3,15
    8000791c:	00dd86b3          	add	a3,s11,a3
    80007920:	0006c503          	lbu	a0,0(a3)
    80007924:	0087d813          	srli	a6,a5,0x8
    80007928:	0087d69b          	srliw	a3,a5,0x8
    8000792c:	f8a401a3          	sb	a0,-125(s0)
    80007930:	28b67663          	bgeu	a2,a1,80007bbc <__printf+0x614>
    80007934:	00f6f693          	andi	a3,a3,15
    80007938:	00dd86b3          	add	a3,s11,a3
    8000793c:	0006c583          	lbu	a1,0(a3)
    80007940:	00c7d513          	srli	a0,a5,0xc
    80007944:	00c7d69b          	srliw	a3,a5,0xc
    80007948:	f8b40223          	sb	a1,-124(s0)
    8000794c:	29067a63          	bgeu	a2,a6,80007be0 <__printf+0x638>
    80007950:	00f6f693          	andi	a3,a3,15
    80007954:	00dd86b3          	add	a3,s11,a3
    80007958:	0006c583          	lbu	a1,0(a3)
    8000795c:	0107d813          	srli	a6,a5,0x10
    80007960:	0107d69b          	srliw	a3,a5,0x10
    80007964:	f8b402a3          	sb	a1,-123(s0)
    80007968:	28a67263          	bgeu	a2,a0,80007bec <__printf+0x644>
    8000796c:	00f6f693          	andi	a3,a3,15
    80007970:	00dd86b3          	add	a3,s11,a3
    80007974:	0006c683          	lbu	a3,0(a3)
    80007978:	0147d79b          	srliw	a5,a5,0x14
    8000797c:	f8d40323          	sb	a3,-122(s0)
    80007980:	21067663          	bgeu	a2,a6,80007b8c <__printf+0x5e4>
    80007984:	02079793          	slli	a5,a5,0x20
    80007988:	0207d793          	srli	a5,a5,0x20
    8000798c:	00fd8db3          	add	s11,s11,a5
    80007990:	000dc683          	lbu	a3,0(s11)
    80007994:	00800793          	li	a5,8
    80007998:	00700c93          	li	s9,7
    8000799c:	f8d403a3          	sb	a3,-121(s0)
    800079a0:	00075c63          	bgez	a4,800079b8 <__printf+0x410>
    800079a4:	f9040713          	addi	a4,s0,-112
    800079a8:	00f70733          	add	a4,a4,a5
    800079ac:	02d00693          	li	a3,45
    800079b0:	fed70823          	sb	a3,-16(a4)
    800079b4:	00078c93          	mv	s9,a5
    800079b8:	f8040793          	addi	a5,s0,-128
    800079bc:	01978cb3          	add	s9,a5,s9
    800079c0:	f7f40d13          	addi	s10,s0,-129
    800079c4:	000cc503          	lbu	a0,0(s9)
    800079c8:	fffc8c93          	addi	s9,s9,-1
    800079cc:	00000097          	auipc	ra,0x0
    800079d0:	9f8080e7          	jalr	-1544(ra) # 800073c4 <consputc>
    800079d4:	ff9d18e3          	bne	s10,s9,800079c4 <__printf+0x41c>
    800079d8:	0100006f          	j	800079e8 <__printf+0x440>
    800079dc:	00000097          	auipc	ra,0x0
    800079e0:	9e8080e7          	jalr	-1560(ra) # 800073c4 <consputc>
    800079e4:	000c8493          	mv	s1,s9
    800079e8:	00094503          	lbu	a0,0(s2)
    800079ec:	c60510e3          	bnez	a0,8000764c <__printf+0xa4>
    800079f0:	e40c0ee3          	beqz	s8,8000784c <__printf+0x2a4>
    800079f4:	00005517          	auipc	a0,0x5
    800079f8:	71c50513          	addi	a0,a0,1820 # 8000d110 <pr>
    800079fc:	00001097          	auipc	ra,0x1
    80007a00:	94c080e7          	jalr	-1716(ra) # 80008348 <release>
    80007a04:	e49ff06f          	j	8000784c <__printf+0x2a4>
    80007a08:	f7843783          	ld	a5,-136(s0)
    80007a0c:	03000513          	li	a0,48
    80007a10:	01000d13          	li	s10,16
    80007a14:	00878713          	addi	a4,a5,8
    80007a18:	0007bc83          	ld	s9,0(a5)
    80007a1c:	f6e43c23          	sd	a4,-136(s0)
    80007a20:	00000097          	auipc	ra,0x0
    80007a24:	9a4080e7          	jalr	-1628(ra) # 800073c4 <consputc>
    80007a28:	07800513          	li	a0,120
    80007a2c:	00000097          	auipc	ra,0x0
    80007a30:	998080e7          	jalr	-1640(ra) # 800073c4 <consputc>
    80007a34:	00002d97          	auipc	s11,0x2
    80007a38:	cd4d8d93          	addi	s11,s11,-812 # 80009708 <digits>
    80007a3c:	03ccd793          	srli	a5,s9,0x3c
    80007a40:	00fd87b3          	add	a5,s11,a5
    80007a44:	0007c503          	lbu	a0,0(a5)
    80007a48:	fffd0d1b          	addiw	s10,s10,-1
    80007a4c:	004c9c93          	slli	s9,s9,0x4
    80007a50:	00000097          	auipc	ra,0x0
    80007a54:	974080e7          	jalr	-1676(ra) # 800073c4 <consputc>
    80007a58:	fe0d12e3          	bnez	s10,80007a3c <__printf+0x494>
    80007a5c:	f8dff06f          	j	800079e8 <__printf+0x440>
    80007a60:	f7843783          	ld	a5,-136(s0)
    80007a64:	0007bc83          	ld	s9,0(a5)
    80007a68:	00878793          	addi	a5,a5,8
    80007a6c:	f6f43c23          	sd	a5,-136(s0)
    80007a70:	000c9a63          	bnez	s9,80007a84 <__printf+0x4dc>
    80007a74:	1080006f          	j	80007b7c <__printf+0x5d4>
    80007a78:	001c8c93          	addi	s9,s9,1
    80007a7c:	00000097          	auipc	ra,0x0
    80007a80:	948080e7          	jalr	-1720(ra) # 800073c4 <consputc>
    80007a84:	000cc503          	lbu	a0,0(s9)
    80007a88:	fe0518e3          	bnez	a0,80007a78 <__printf+0x4d0>
    80007a8c:	f5dff06f          	j	800079e8 <__printf+0x440>
    80007a90:	02500513          	li	a0,37
    80007a94:	00000097          	auipc	ra,0x0
    80007a98:	930080e7          	jalr	-1744(ra) # 800073c4 <consputc>
    80007a9c:	000c8513          	mv	a0,s9
    80007aa0:	00000097          	auipc	ra,0x0
    80007aa4:	924080e7          	jalr	-1756(ra) # 800073c4 <consputc>
    80007aa8:	f41ff06f          	j	800079e8 <__printf+0x440>
    80007aac:	02500513          	li	a0,37
    80007ab0:	00000097          	auipc	ra,0x0
    80007ab4:	914080e7          	jalr	-1772(ra) # 800073c4 <consputc>
    80007ab8:	f31ff06f          	j	800079e8 <__printf+0x440>
    80007abc:	00030513          	mv	a0,t1
    80007ac0:	00000097          	auipc	ra,0x0
    80007ac4:	7bc080e7          	jalr	1980(ra) # 8000827c <acquire>
    80007ac8:	b4dff06f          	j	80007614 <__printf+0x6c>
    80007acc:	40c0053b          	negw	a0,a2
    80007ad0:	00a00713          	li	a4,10
    80007ad4:	02e576bb          	remuw	a3,a0,a4
    80007ad8:	00002d97          	auipc	s11,0x2
    80007adc:	c30d8d93          	addi	s11,s11,-976 # 80009708 <digits>
    80007ae0:	ff700593          	li	a1,-9
    80007ae4:	02069693          	slli	a3,a3,0x20
    80007ae8:	0206d693          	srli	a3,a3,0x20
    80007aec:	00dd86b3          	add	a3,s11,a3
    80007af0:	0006c683          	lbu	a3,0(a3)
    80007af4:	02e557bb          	divuw	a5,a0,a4
    80007af8:	f8d40023          	sb	a3,-128(s0)
    80007afc:	10b65e63          	bge	a2,a1,80007c18 <__printf+0x670>
    80007b00:	06300593          	li	a1,99
    80007b04:	02e7f6bb          	remuw	a3,a5,a4
    80007b08:	02069693          	slli	a3,a3,0x20
    80007b0c:	0206d693          	srli	a3,a3,0x20
    80007b10:	00dd86b3          	add	a3,s11,a3
    80007b14:	0006c683          	lbu	a3,0(a3)
    80007b18:	02e7d73b          	divuw	a4,a5,a4
    80007b1c:	00200793          	li	a5,2
    80007b20:	f8d400a3          	sb	a3,-127(s0)
    80007b24:	bca5ece3          	bltu	a1,a0,800076fc <__printf+0x154>
    80007b28:	ce5ff06f          	j	8000780c <__printf+0x264>
    80007b2c:	40e007bb          	negw	a5,a4
    80007b30:	00002d97          	auipc	s11,0x2
    80007b34:	bd8d8d93          	addi	s11,s11,-1064 # 80009708 <digits>
    80007b38:	00f7f693          	andi	a3,a5,15
    80007b3c:	00dd86b3          	add	a3,s11,a3
    80007b40:	0006c583          	lbu	a1,0(a3)
    80007b44:	ff100613          	li	a2,-15
    80007b48:	0047d69b          	srliw	a3,a5,0x4
    80007b4c:	f8b40023          	sb	a1,-128(s0)
    80007b50:	0047d59b          	srliw	a1,a5,0x4
    80007b54:	0ac75e63          	bge	a4,a2,80007c10 <__printf+0x668>
    80007b58:	00f6f693          	andi	a3,a3,15
    80007b5c:	00dd86b3          	add	a3,s11,a3
    80007b60:	0006c603          	lbu	a2,0(a3)
    80007b64:	00f00693          	li	a3,15
    80007b68:	0087d79b          	srliw	a5,a5,0x8
    80007b6c:	f8c400a3          	sb	a2,-127(s0)
    80007b70:	d8b6e4e3          	bltu	a3,a1,800078f8 <__printf+0x350>
    80007b74:	00200793          	li	a5,2
    80007b78:	e2dff06f          	j	800079a4 <__printf+0x3fc>
    80007b7c:	00002c97          	auipc	s9,0x2
    80007b80:	b6cc8c93          	addi	s9,s9,-1172 # 800096e8 <CONSOLE_STATUS+0x6d8>
    80007b84:	02800513          	li	a0,40
    80007b88:	ef1ff06f          	j	80007a78 <__printf+0x4d0>
    80007b8c:	00700793          	li	a5,7
    80007b90:	00600c93          	li	s9,6
    80007b94:	e0dff06f          	j	800079a0 <__printf+0x3f8>
    80007b98:	00700793          	li	a5,7
    80007b9c:	00600c93          	li	s9,6
    80007ba0:	c69ff06f          	j	80007808 <__printf+0x260>
    80007ba4:	00300793          	li	a5,3
    80007ba8:	00200c93          	li	s9,2
    80007bac:	c5dff06f          	j	80007808 <__printf+0x260>
    80007bb0:	00300793          	li	a5,3
    80007bb4:	00200c93          	li	s9,2
    80007bb8:	de9ff06f          	j	800079a0 <__printf+0x3f8>
    80007bbc:	00400793          	li	a5,4
    80007bc0:	00300c93          	li	s9,3
    80007bc4:	dddff06f          	j	800079a0 <__printf+0x3f8>
    80007bc8:	00400793          	li	a5,4
    80007bcc:	00300c93          	li	s9,3
    80007bd0:	c39ff06f          	j	80007808 <__printf+0x260>
    80007bd4:	00500793          	li	a5,5
    80007bd8:	00400c93          	li	s9,4
    80007bdc:	c2dff06f          	j	80007808 <__printf+0x260>
    80007be0:	00500793          	li	a5,5
    80007be4:	00400c93          	li	s9,4
    80007be8:	db9ff06f          	j	800079a0 <__printf+0x3f8>
    80007bec:	00600793          	li	a5,6
    80007bf0:	00500c93          	li	s9,5
    80007bf4:	dadff06f          	j	800079a0 <__printf+0x3f8>
    80007bf8:	00600793          	li	a5,6
    80007bfc:	00500c93          	li	s9,5
    80007c00:	c09ff06f          	j	80007808 <__printf+0x260>
    80007c04:	00800793          	li	a5,8
    80007c08:	00700c93          	li	s9,7
    80007c0c:	bfdff06f          	j	80007808 <__printf+0x260>
    80007c10:	00100793          	li	a5,1
    80007c14:	d91ff06f          	j	800079a4 <__printf+0x3fc>
    80007c18:	00100793          	li	a5,1
    80007c1c:	bf1ff06f          	j	8000780c <__printf+0x264>
    80007c20:	00900793          	li	a5,9
    80007c24:	00800c93          	li	s9,8
    80007c28:	be1ff06f          	j	80007808 <__printf+0x260>
    80007c2c:	00002517          	auipc	a0,0x2
    80007c30:	ac450513          	addi	a0,a0,-1340 # 800096f0 <CONSOLE_STATUS+0x6e0>
    80007c34:	00000097          	auipc	ra,0x0
    80007c38:	918080e7          	jalr	-1768(ra) # 8000754c <panic>

0000000080007c3c <printfinit>:
    80007c3c:	fe010113          	addi	sp,sp,-32
    80007c40:	00813823          	sd	s0,16(sp)
    80007c44:	00913423          	sd	s1,8(sp)
    80007c48:	00113c23          	sd	ra,24(sp)
    80007c4c:	02010413          	addi	s0,sp,32
    80007c50:	00005497          	auipc	s1,0x5
    80007c54:	4c048493          	addi	s1,s1,1216 # 8000d110 <pr>
    80007c58:	00048513          	mv	a0,s1
    80007c5c:	00002597          	auipc	a1,0x2
    80007c60:	aa458593          	addi	a1,a1,-1372 # 80009700 <CONSOLE_STATUS+0x6f0>
    80007c64:	00000097          	auipc	ra,0x0
    80007c68:	5f4080e7          	jalr	1524(ra) # 80008258 <initlock>
    80007c6c:	01813083          	ld	ra,24(sp)
    80007c70:	01013403          	ld	s0,16(sp)
    80007c74:	0004ac23          	sw	zero,24(s1)
    80007c78:	00813483          	ld	s1,8(sp)
    80007c7c:	02010113          	addi	sp,sp,32
    80007c80:	00008067          	ret

0000000080007c84 <uartinit>:
    80007c84:	ff010113          	addi	sp,sp,-16
    80007c88:	00813423          	sd	s0,8(sp)
    80007c8c:	01010413          	addi	s0,sp,16
    80007c90:	100007b7          	lui	a5,0x10000
    80007c94:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>
    80007c98:	f8000713          	li	a4,-128
    80007c9c:	00e781a3          	sb	a4,3(a5)
    80007ca0:	00300713          	li	a4,3
    80007ca4:	00e78023          	sb	a4,0(a5)
    80007ca8:	000780a3          	sb	zero,1(a5)
    80007cac:	00e781a3          	sb	a4,3(a5)
    80007cb0:	00700693          	li	a3,7
    80007cb4:	00d78123          	sb	a3,2(a5)
    80007cb8:	00e780a3          	sb	a4,1(a5)
    80007cbc:	00813403          	ld	s0,8(sp)
    80007cc0:	01010113          	addi	sp,sp,16
    80007cc4:	00008067          	ret

0000000080007cc8 <uartputc>:
    80007cc8:	00004797          	auipc	a5,0x4
    80007ccc:	ef07a783          	lw	a5,-272(a5) # 8000bbb8 <panicked>
    80007cd0:	00078463          	beqz	a5,80007cd8 <uartputc+0x10>
    80007cd4:	0000006f          	j	80007cd4 <uartputc+0xc>
    80007cd8:	fd010113          	addi	sp,sp,-48
    80007cdc:	02813023          	sd	s0,32(sp)
    80007ce0:	00913c23          	sd	s1,24(sp)
    80007ce4:	01213823          	sd	s2,16(sp)
    80007ce8:	01313423          	sd	s3,8(sp)
    80007cec:	02113423          	sd	ra,40(sp)
    80007cf0:	03010413          	addi	s0,sp,48
    80007cf4:	00004917          	auipc	s2,0x4
    80007cf8:	ecc90913          	addi	s2,s2,-308 # 8000bbc0 <uart_tx_r>
    80007cfc:	00093783          	ld	a5,0(s2)
    80007d00:	00004497          	auipc	s1,0x4
    80007d04:	ec848493          	addi	s1,s1,-312 # 8000bbc8 <uart_tx_w>
    80007d08:	0004b703          	ld	a4,0(s1)
    80007d0c:	02078693          	addi	a3,a5,32
    80007d10:	00050993          	mv	s3,a0
    80007d14:	02e69c63          	bne	a3,a4,80007d4c <uartputc+0x84>
    80007d18:	00001097          	auipc	ra,0x1
    80007d1c:	834080e7          	jalr	-1996(ra) # 8000854c <push_on>
    80007d20:	00093783          	ld	a5,0(s2)
    80007d24:	0004b703          	ld	a4,0(s1)
    80007d28:	02078793          	addi	a5,a5,32
    80007d2c:	00e79463          	bne	a5,a4,80007d34 <uartputc+0x6c>
    80007d30:	0000006f          	j	80007d30 <uartputc+0x68>
    80007d34:	00001097          	auipc	ra,0x1
    80007d38:	88c080e7          	jalr	-1908(ra) # 800085c0 <pop_on>
    80007d3c:	00093783          	ld	a5,0(s2)
    80007d40:	0004b703          	ld	a4,0(s1)
    80007d44:	02078693          	addi	a3,a5,32
    80007d48:	fce688e3          	beq	a3,a4,80007d18 <uartputc+0x50>
    80007d4c:	01f77693          	andi	a3,a4,31
    80007d50:	00005597          	auipc	a1,0x5
    80007d54:	3e058593          	addi	a1,a1,992 # 8000d130 <uart_tx_buf>
    80007d58:	00d586b3          	add	a3,a1,a3
    80007d5c:	00170713          	addi	a4,a4,1
    80007d60:	01368023          	sb	s3,0(a3)
    80007d64:	00e4b023          	sd	a4,0(s1)
    80007d68:	10000637          	lui	a2,0x10000
    80007d6c:	02f71063          	bne	a4,a5,80007d8c <uartputc+0xc4>
    80007d70:	0340006f          	j	80007da4 <uartputc+0xdc>
    80007d74:	00074703          	lbu	a4,0(a4)
    80007d78:	00f93023          	sd	a5,0(s2)
    80007d7c:	00e60023          	sb	a4,0(a2) # 10000000 <_entry-0x70000000>
    80007d80:	00093783          	ld	a5,0(s2)
    80007d84:	0004b703          	ld	a4,0(s1)
    80007d88:	00f70e63          	beq	a4,a5,80007da4 <uartputc+0xdc>
    80007d8c:	00564683          	lbu	a3,5(a2)
    80007d90:	01f7f713          	andi	a4,a5,31
    80007d94:	00e58733          	add	a4,a1,a4
    80007d98:	0206f693          	andi	a3,a3,32
    80007d9c:	00178793          	addi	a5,a5,1
    80007da0:	fc069ae3          	bnez	a3,80007d74 <uartputc+0xac>
    80007da4:	02813083          	ld	ra,40(sp)
    80007da8:	02013403          	ld	s0,32(sp)
    80007dac:	01813483          	ld	s1,24(sp)
    80007db0:	01013903          	ld	s2,16(sp)
    80007db4:	00813983          	ld	s3,8(sp)
    80007db8:	03010113          	addi	sp,sp,48
    80007dbc:	00008067          	ret

0000000080007dc0 <uartputc_sync>:
    80007dc0:	ff010113          	addi	sp,sp,-16
    80007dc4:	00813423          	sd	s0,8(sp)
    80007dc8:	01010413          	addi	s0,sp,16
    80007dcc:	00004717          	auipc	a4,0x4
    80007dd0:	dec72703          	lw	a4,-532(a4) # 8000bbb8 <panicked>
    80007dd4:	02071663          	bnez	a4,80007e00 <uartputc_sync+0x40>
    80007dd8:	00050793          	mv	a5,a0
    80007ddc:	100006b7          	lui	a3,0x10000
    80007de0:	0056c703          	lbu	a4,5(a3) # 10000005 <_entry-0x6ffffffb>
    80007de4:	02077713          	andi	a4,a4,32
    80007de8:	fe070ce3          	beqz	a4,80007de0 <uartputc_sync+0x20>
    80007dec:	0ff7f793          	andi	a5,a5,255
    80007df0:	00f68023          	sb	a5,0(a3)
    80007df4:	00813403          	ld	s0,8(sp)
    80007df8:	01010113          	addi	sp,sp,16
    80007dfc:	00008067          	ret
    80007e00:	0000006f          	j	80007e00 <uartputc_sync+0x40>

0000000080007e04 <uartstart>:
    80007e04:	ff010113          	addi	sp,sp,-16
    80007e08:	00813423          	sd	s0,8(sp)
    80007e0c:	01010413          	addi	s0,sp,16
    80007e10:	00004617          	auipc	a2,0x4
    80007e14:	db060613          	addi	a2,a2,-592 # 8000bbc0 <uart_tx_r>
    80007e18:	00004517          	auipc	a0,0x4
    80007e1c:	db050513          	addi	a0,a0,-592 # 8000bbc8 <uart_tx_w>
    80007e20:	00063783          	ld	a5,0(a2)
    80007e24:	00053703          	ld	a4,0(a0)
    80007e28:	04f70263          	beq	a4,a5,80007e6c <uartstart+0x68>
    80007e2c:	100005b7          	lui	a1,0x10000
    80007e30:	00005817          	auipc	a6,0x5
    80007e34:	30080813          	addi	a6,a6,768 # 8000d130 <uart_tx_buf>
    80007e38:	01c0006f          	j	80007e54 <uartstart+0x50>
    80007e3c:	0006c703          	lbu	a4,0(a3)
    80007e40:	00f63023          	sd	a5,0(a2)
    80007e44:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80007e48:	00063783          	ld	a5,0(a2)
    80007e4c:	00053703          	ld	a4,0(a0)
    80007e50:	00f70e63          	beq	a4,a5,80007e6c <uartstart+0x68>
    80007e54:	01f7f713          	andi	a4,a5,31
    80007e58:	00e806b3          	add	a3,a6,a4
    80007e5c:	0055c703          	lbu	a4,5(a1)
    80007e60:	00178793          	addi	a5,a5,1
    80007e64:	02077713          	andi	a4,a4,32
    80007e68:	fc071ae3          	bnez	a4,80007e3c <uartstart+0x38>
    80007e6c:	00813403          	ld	s0,8(sp)
    80007e70:	01010113          	addi	sp,sp,16
    80007e74:	00008067          	ret

0000000080007e78 <uartgetc>:
    80007e78:	ff010113          	addi	sp,sp,-16
    80007e7c:	00813423          	sd	s0,8(sp)
    80007e80:	01010413          	addi	s0,sp,16
    80007e84:	10000737          	lui	a4,0x10000
    80007e88:	00574783          	lbu	a5,5(a4) # 10000005 <_entry-0x6ffffffb>
    80007e8c:	0017f793          	andi	a5,a5,1
    80007e90:	00078c63          	beqz	a5,80007ea8 <uartgetc+0x30>
    80007e94:	00074503          	lbu	a0,0(a4)
    80007e98:	0ff57513          	andi	a0,a0,255
    80007e9c:	00813403          	ld	s0,8(sp)
    80007ea0:	01010113          	addi	sp,sp,16
    80007ea4:	00008067          	ret
    80007ea8:	fff00513          	li	a0,-1
    80007eac:	ff1ff06f          	j	80007e9c <uartgetc+0x24>

0000000080007eb0 <uartintr>:
    80007eb0:	100007b7          	lui	a5,0x10000
    80007eb4:	0057c783          	lbu	a5,5(a5) # 10000005 <_entry-0x6ffffffb>
    80007eb8:	0017f793          	andi	a5,a5,1
    80007ebc:	0a078463          	beqz	a5,80007f64 <uartintr+0xb4>
    80007ec0:	fe010113          	addi	sp,sp,-32
    80007ec4:	00813823          	sd	s0,16(sp)
    80007ec8:	00913423          	sd	s1,8(sp)
    80007ecc:	00113c23          	sd	ra,24(sp)
    80007ed0:	02010413          	addi	s0,sp,32
    80007ed4:	100004b7          	lui	s1,0x10000
    80007ed8:	0004c503          	lbu	a0,0(s1) # 10000000 <_entry-0x70000000>
    80007edc:	0ff57513          	andi	a0,a0,255
    80007ee0:	fffff097          	auipc	ra,0xfffff
    80007ee4:	534080e7          	jalr	1332(ra) # 80007414 <consoleintr>
    80007ee8:	0054c783          	lbu	a5,5(s1)
    80007eec:	0017f793          	andi	a5,a5,1
    80007ef0:	fe0794e3          	bnez	a5,80007ed8 <uartintr+0x28>
    80007ef4:	00004617          	auipc	a2,0x4
    80007ef8:	ccc60613          	addi	a2,a2,-820 # 8000bbc0 <uart_tx_r>
    80007efc:	00004517          	auipc	a0,0x4
    80007f00:	ccc50513          	addi	a0,a0,-820 # 8000bbc8 <uart_tx_w>
    80007f04:	00063783          	ld	a5,0(a2)
    80007f08:	00053703          	ld	a4,0(a0)
    80007f0c:	04f70263          	beq	a4,a5,80007f50 <uartintr+0xa0>
    80007f10:	100005b7          	lui	a1,0x10000
    80007f14:	00005817          	auipc	a6,0x5
    80007f18:	21c80813          	addi	a6,a6,540 # 8000d130 <uart_tx_buf>
    80007f1c:	01c0006f          	j	80007f38 <uartintr+0x88>
    80007f20:	0006c703          	lbu	a4,0(a3)
    80007f24:	00f63023          	sd	a5,0(a2)
    80007f28:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80007f2c:	00063783          	ld	a5,0(a2)
    80007f30:	00053703          	ld	a4,0(a0)
    80007f34:	00f70e63          	beq	a4,a5,80007f50 <uartintr+0xa0>
    80007f38:	01f7f713          	andi	a4,a5,31
    80007f3c:	00e806b3          	add	a3,a6,a4
    80007f40:	0055c703          	lbu	a4,5(a1)
    80007f44:	00178793          	addi	a5,a5,1
    80007f48:	02077713          	andi	a4,a4,32
    80007f4c:	fc071ae3          	bnez	a4,80007f20 <uartintr+0x70>
    80007f50:	01813083          	ld	ra,24(sp)
    80007f54:	01013403          	ld	s0,16(sp)
    80007f58:	00813483          	ld	s1,8(sp)
    80007f5c:	02010113          	addi	sp,sp,32
    80007f60:	00008067          	ret
    80007f64:	00004617          	auipc	a2,0x4
    80007f68:	c5c60613          	addi	a2,a2,-932 # 8000bbc0 <uart_tx_r>
    80007f6c:	00004517          	auipc	a0,0x4
    80007f70:	c5c50513          	addi	a0,a0,-932 # 8000bbc8 <uart_tx_w>
    80007f74:	00063783          	ld	a5,0(a2)
    80007f78:	00053703          	ld	a4,0(a0)
    80007f7c:	04f70263          	beq	a4,a5,80007fc0 <uartintr+0x110>
    80007f80:	100005b7          	lui	a1,0x10000
    80007f84:	00005817          	auipc	a6,0x5
    80007f88:	1ac80813          	addi	a6,a6,428 # 8000d130 <uart_tx_buf>
    80007f8c:	01c0006f          	j	80007fa8 <uartintr+0xf8>
    80007f90:	0006c703          	lbu	a4,0(a3)
    80007f94:	00f63023          	sd	a5,0(a2)
    80007f98:	00e58023          	sb	a4,0(a1) # 10000000 <_entry-0x70000000>
    80007f9c:	00063783          	ld	a5,0(a2)
    80007fa0:	00053703          	ld	a4,0(a0)
    80007fa4:	02f70063          	beq	a4,a5,80007fc4 <uartintr+0x114>
    80007fa8:	01f7f713          	andi	a4,a5,31
    80007fac:	00e806b3          	add	a3,a6,a4
    80007fb0:	0055c703          	lbu	a4,5(a1)
    80007fb4:	00178793          	addi	a5,a5,1
    80007fb8:	02077713          	andi	a4,a4,32
    80007fbc:	fc071ae3          	bnez	a4,80007f90 <uartintr+0xe0>
    80007fc0:	00008067          	ret
    80007fc4:	00008067          	ret

0000000080007fc8 <kinit>:
    80007fc8:	fc010113          	addi	sp,sp,-64
    80007fcc:	02913423          	sd	s1,40(sp)
    80007fd0:	fffff7b7          	lui	a5,0xfffff
    80007fd4:	00006497          	auipc	s1,0x6
    80007fd8:	17b48493          	addi	s1,s1,379 # 8000e14f <end+0xfff>
    80007fdc:	02813823          	sd	s0,48(sp)
    80007fe0:	01313c23          	sd	s3,24(sp)
    80007fe4:	00f4f4b3          	and	s1,s1,a5
    80007fe8:	02113c23          	sd	ra,56(sp)
    80007fec:	03213023          	sd	s2,32(sp)
    80007ff0:	01413823          	sd	s4,16(sp)
    80007ff4:	01513423          	sd	s5,8(sp)
    80007ff8:	04010413          	addi	s0,sp,64
    80007ffc:	000017b7          	lui	a5,0x1
    80008000:	01100993          	li	s3,17
    80008004:	00f487b3          	add	a5,s1,a5
    80008008:	01b99993          	slli	s3,s3,0x1b
    8000800c:	06f9e063          	bltu	s3,a5,8000806c <kinit+0xa4>
    80008010:	00005a97          	auipc	s5,0x5
    80008014:	140a8a93          	addi	s5,s5,320 # 8000d150 <end>
    80008018:	0754ec63          	bltu	s1,s5,80008090 <kinit+0xc8>
    8000801c:	0734fa63          	bgeu	s1,s3,80008090 <kinit+0xc8>
    80008020:	00088a37          	lui	s4,0x88
    80008024:	fffa0a13          	addi	s4,s4,-1 # 87fff <_entry-0x7ff78001>
    80008028:	00004917          	auipc	s2,0x4
    8000802c:	ba890913          	addi	s2,s2,-1112 # 8000bbd0 <kmem>
    80008030:	00ca1a13          	slli	s4,s4,0xc
    80008034:	0140006f          	j	80008048 <kinit+0x80>
    80008038:	000017b7          	lui	a5,0x1
    8000803c:	00f484b3          	add	s1,s1,a5
    80008040:	0554e863          	bltu	s1,s5,80008090 <kinit+0xc8>
    80008044:	0534f663          	bgeu	s1,s3,80008090 <kinit+0xc8>
    80008048:	00001637          	lui	a2,0x1
    8000804c:	00100593          	li	a1,1
    80008050:	00048513          	mv	a0,s1
    80008054:	00000097          	auipc	ra,0x0
    80008058:	5e4080e7          	jalr	1508(ra) # 80008638 <__memset>
    8000805c:	00093783          	ld	a5,0(s2)
    80008060:	00f4b023          	sd	a5,0(s1)
    80008064:	00993023          	sd	s1,0(s2)
    80008068:	fd4498e3          	bne	s1,s4,80008038 <kinit+0x70>
    8000806c:	03813083          	ld	ra,56(sp)
    80008070:	03013403          	ld	s0,48(sp)
    80008074:	02813483          	ld	s1,40(sp)
    80008078:	02013903          	ld	s2,32(sp)
    8000807c:	01813983          	ld	s3,24(sp)
    80008080:	01013a03          	ld	s4,16(sp)
    80008084:	00813a83          	ld	s5,8(sp)
    80008088:	04010113          	addi	sp,sp,64
    8000808c:	00008067          	ret
    80008090:	00001517          	auipc	a0,0x1
    80008094:	69050513          	addi	a0,a0,1680 # 80009720 <digits+0x18>
    80008098:	fffff097          	auipc	ra,0xfffff
    8000809c:	4b4080e7          	jalr	1204(ra) # 8000754c <panic>

00000000800080a0 <freerange>:
    800080a0:	fc010113          	addi	sp,sp,-64
    800080a4:	000017b7          	lui	a5,0x1
    800080a8:	02913423          	sd	s1,40(sp)
    800080ac:	fff78493          	addi	s1,a5,-1 # fff <_entry-0x7ffff001>
    800080b0:	009504b3          	add	s1,a0,s1
    800080b4:	fffff537          	lui	a0,0xfffff
    800080b8:	02813823          	sd	s0,48(sp)
    800080bc:	02113c23          	sd	ra,56(sp)
    800080c0:	03213023          	sd	s2,32(sp)
    800080c4:	01313c23          	sd	s3,24(sp)
    800080c8:	01413823          	sd	s4,16(sp)
    800080cc:	01513423          	sd	s5,8(sp)
    800080d0:	01613023          	sd	s6,0(sp)
    800080d4:	04010413          	addi	s0,sp,64
    800080d8:	00a4f4b3          	and	s1,s1,a0
    800080dc:	00f487b3          	add	a5,s1,a5
    800080e0:	06f5e463          	bltu	a1,a5,80008148 <freerange+0xa8>
    800080e4:	00005a97          	auipc	s5,0x5
    800080e8:	06ca8a93          	addi	s5,s5,108 # 8000d150 <end>
    800080ec:	0954e263          	bltu	s1,s5,80008170 <freerange+0xd0>
    800080f0:	01100993          	li	s3,17
    800080f4:	01b99993          	slli	s3,s3,0x1b
    800080f8:	0734fc63          	bgeu	s1,s3,80008170 <freerange+0xd0>
    800080fc:	00058a13          	mv	s4,a1
    80008100:	00004917          	auipc	s2,0x4
    80008104:	ad090913          	addi	s2,s2,-1328 # 8000bbd0 <kmem>
    80008108:	00002b37          	lui	s6,0x2
    8000810c:	0140006f          	j	80008120 <freerange+0x80>
    80008110:	000017b7          	lui	a5,0x1
    80008114:	00f484b3          	add	s1,s1,a5
    80008118:	0554ec63          	bltu	s1,s5,80008170 <freerange+0xd0>
    8000811c:	0534fa63          	bgeu	s1,s3,80008170 <freerange+0xd0>
    80008120:	00001637          	lui	a2,0x1
    80008124:	00100593          	li	a1,1
    80008128:	00048513          	mv	a0,s1
    8000812c:	00000097          	auipc	ra,0x0
    80008130:	50c080e7          	jalr	1292(ra) # 80008638 <__memset>
    80008134:	00093703          	ld	a4,0(s2)
    80008138:	016487b3          	add	a5,s1,s6
    8000813c:	00e4b023          	sd	a4,0(s1)
    80008140:	00993023          	sd	s1,0(s2)
    80008144:	fcfa76e3          	bgeu	s4,a5,80008110 <freerange+0x70>
    80008148:	03813083          	ld	ra,56(sp)
    8000814c:	03013403          	ld	s0,48(sp)
    80008150:	02813483          	ld	s1,40(sp)
    80008154:	02013903          	ld	s2,32(sp)
    80008158:	01813983          	ld	s3,24(sp)
    8000815c:	01013a03          	ld	s4,16(sp)
    80008160:	00813a83          	ld	s5,8(sp)
    80008164:	00013b03          	ld	s6,0(sp)
    80008168:	04010113          	addi	sp,sp,64
    8000816c:	00008067          	ret
    80008170:	00001517          	auipc	a0,0x1
    80008174:	5b050513          	addi	a0,a0,1456 # 80009720 <digits+0x18>
    80008178:	fffff097          	auipc	ra,0xfffff
    8000817c:	3d4080e7          	jalr	980(ra) # 8000754c <panic>

0000000080008180 <kfree>:
    80008180:	fe010113          	addi	sp,sp,-32
    80008184:	00813823          	sd	s0,16(sp)
    80008188:	00113c23          	sd	ra,24(sp)
    8000818c:	00913423          	sd	s1,8(sp)
    80008190:	02010413          	addi	s0,sp,32
    80008194:	03451793          	slli	a5,a0,0x34
    80008198:	04079c63          	bnez	a5,800081f0 <kfree+0x70>
    8000819c:	00005797          	auipc	a5,0x5
    800081a0:	fb478793          	addi	a5,a5,-76 # 8000d150 <end>
    800081a4:	00050493          	mv	s1,a0
    800081a8:	04f56463          	bltu	a0,a5,800081f0 <kfree+0x70>
    800081ac:	01100793          	li	a5,17
    800081b0:	01b79793          	slli	a5,a5,0x1b
    800081b4:	02f57e63          	bgeu	a0,a5,800081f0 <kfree+0x70>
    800081b8:	00001637          	lui	a2,0x1
    800081bc:	00100593          	li	a1,1
    800081c0:	00000097          	auipc	ra,0x0
    800081c4:	478080e7          	jalr	1144(ra) # 80008638 <__memset>
    800081c8:	00004797          	auipc	a5,0x4
    800081cc:	a0878793          	addi	a5,a5,-1528 # 8000bbd0 <kmem>
    800081d0:	0007b703          	ld	a4,0(a5)
    800081d4:	01813083          	ld	ra,24(sp)
    800081d8:	01013403          	ld	s0,16(sp)
    800081dc:	00e4b023          	sd	a4,0(s1)
    800081e0:	0097b023          	sd	s1,0(a5)
    800081e4:	00813483          	ld	s1,8(sp)
    800081e8:	02010113          	addi	sp,sp,32
    800081ec:	00008067          	ret
    800081f0:	00001517          	auipc	a0,0x1
    800081f4:	53050513          	addi	a0,a0,1328 # 80009720 <digits+0x18>
    800081f8:	fffff097          	auipc	ra,0xfffff
    800081fc:	354080e7          	jalr	852(ra) # 8000754c <panic>

0000000080008200 <kalloc>:
    80008200:	fe010113          	addi	sp,sp,-32
    80008204:	00813823          	sd	s0,16(sp)
    80008208:	00913423          	sd	s1,8(sp)
    8000820c:	00113c23          	sd	ra,24(sp)
    80008210:	02010413          	addi	s0,sp,32
    80008214:	00004797          	auipc	a5,0x4
    80008218:	9bc78793          	addi	a5,a5,-1604 # 8000bbd0 <kmem>
    8000821c:	0007b483          	ld	s1,0(a5)
    80008220:	02048063          	beqz	s1,80008240 <kalloc+0x40>
    80008224:	0004b703          	ld	a4,0(s1)
    80008228:	00001637          	lui	a2,0x1
    8000822c:	00500593          	li	a1,5
    80008230:	00048513          	mv	a0,s1
    80008234:	00e7b023          	sd	a4,0(a5)
    80008238:	00000097          	auipc	ra,0x0
    8000823c:	400080e7          	jalr	1024(ra) # 80008638 <__memset>
    80008240:	01813083          	ld	ra,24(sp)
    80008244:	01013403          	ld	s0,16(sp)
    80008248:	00048513          	mv	a0,s1
    8000824c:	00813483          	ld	s1,8(sp)
    80008250:	02010113          	addi	sp,sp,32
    80008254:	00008067          	ret

0000000080008258 <initlock>:
    80008258:	ff010113          	addi	sp,sp,-16
    8000825c:	00813423          	sd	s0,8(sp)
    80008260:	01010413          	addi	s0,sp,16
    80008264:	00813403          	ld	s0,8(sp)
    80008268:	00b53423          	sd	a1,8(a0)
    8000826c:	00052023          	sw	zero,0(a0)
    80008270:	00053823          	sd	zero,16(a0)
    80008274:	01010113          	addi	sp,sp,16
    80008278:	00008067          	ret

000000008000827c <acquire>:
    8000827c:	fe010113          	addi	sp,sp,-32
    80008280:	00813823          	sd	s0,16(sp)
    80008284:	00913423          	sd	s1,8(sp)
    80008288:	00113c23          	sd	ra,24(sp)
    8000828c:	01213023          	sd	s2,0(sp)
    80008290:	02010413          	addi	s0,sp,32
    80008294:	00050493          	mv	s1,a0
    80008298:	10002973          	csrr	s2,sstatus
    8000829c:	100027f3          	csrr	a5,sstatus
    800082a0:	ffd7f793          	andi	a5,a5,-3
    800082a4:	10079073          	csrw	sstatus,a5
    800082a8:	fffff097          	auipc	ra,0xfffff
    800082ac:	8ec080e7          	jalr	-1812(ra) # 80006b94 <mycpu>
    800082b0:	07852783          	lw	a5,120(a0)
    800082b4:	06078e63          	beqz	a5,80008330 <acquire+0xb4>
    800082b8:	fffff097          	auipc	ra,0xfffff
    800082bc:	8dc080e7          	jalr	-1828(ra) # 80006b94 <mycpu>
    800082c0:	07852783          	lw	a5,120(a0)
    800082c4:	0004a703          	lw	a4,0(s1)
    800082c8:	0017879b          	addiw	a5,a5,1
    800082cc:	06f52c23          	sw	a5,120(a0)
    800082d0:	04071063          	bnez	a4,80008310 <acquire+0x94>
    800082d4:	00100713          	li	a4,1
    800082d8:	00070793          	mv	a5,a4
    800082dc:	0cf4a7af          	amoswap.w.aq	a5,a5,(s1)
    800082e0:	0007879b          	sext.w	a5,a5
    800082e4:	fe079ae3          	bnez	a5,800082d8 <acquire+0x5c>
    800082e8:	0ff0000f          	fence
    800082ec:	fffff097          	auipc	ra,0xfffff
    800082f0:	8a8080e7          	jalr	-1880(ra) # 80006b94 <mycpu>
    800082f4:	01813083          	ld	ra,24(sp)
    800082f8:	01013403          	ld	s0,16(sp)
    800082fc:	00a4b823          	sd	a0,16(s1)
    80008300:	00013903          	ld	s2,0(sp)
    80008304:	00813483          	ld	s1,8(sp)
    80008308:	02010113          	addi	sp,sp,32
    8000830c:	00008067          	ret
    80008310:	0104b903          	ld	s2,16(s1)
    80008314:	fffff097          	auipc	ra,0xfffff
    80008318:	880080e7          	jalr	-1920(ra) # 80006b94 <mycpu>
    8000831c:	faa91ce3          	bne	s2,a0,800082d4 <acquire+0x58>
    80008320:	00001517          	auipc	a0,0x1
    80008324:	40850513          	addi	a0,a0,1032 # 80009728 <digits+0x20>
    80008328:	fffff097          	auipc	ra,0xfffff
    8000832c:	224080e7          	jalr	548(ra) # 8000754c <panic>
    80008330:	00195913          	srli	s2,s2,0x1
    80008334:	fffff097          	auipc	ra,0xfffff
    80008338:	860080e7          	jalr	-1952(ra) # 80006b94 <mycpu>
    8000833c:	00197913          	andi	s2,s2,1
    80008340:	07252e23          	sw	s2,124(a0)
    80008344:	f75ff06f          	j	800082b8 <acquire+0x3c>

0000000080008348 <release>:
    80008348:	fe010113          	addi	sp,sp,-32
    8000834c:	00813823          	sd	s0,16(sp)
    80008350:	00113c23          	sd	ra,24(sp)
    80008354:	00913423          	sd	s1,8(sp)
    80008358:	01213023          	sd	s2,0(sp)
    8000835c:	02010413          	addi	s0,sp,32
    80008360:	00052783          	lw	a5,0(a0)
    80008364:	00079a63          	bnez	a5,80008378 <release+0x30>
    80008368:	00001517          	auipc	a0,0x1
    8000836c:	3c850513          	addi	a0,a0,968 # 80009730 <digits+0x28>
    80008370:	fffff097          	auipc	ra,0xfffff
    80008374:	1dc080e7          	jalr	476(ra) # 8000754c <panic>
    80008378:	01053903          	ld	s2,16(a0)
    8000837c:	00050493          	mv	s1,a0
    80008380:	fffff097          	auipc	ra,0xfffff
    80008384:	814080e7          	jalr	-2028(ra) # 80006b94 <mycpu>
    80008388:	fea910e3          	bne	s2,a0,80008368 <release+0x20>
    8000838c:	0004b823          	sd	zero,16(s1)
    80008390:	0ff0000f          	fence
    80008394:	0f50000f          	fence	iorw,ow
    80008398:	0804a02f          	amoswap.w	zero,zero,(s1)
    8000839c:	ffffe097          	auipc	ra,0xffffe
    800083a0:	7f8080e7          	jalr	2040(ra) # 80006b94 <mycpu>
    800083a4:	100027f3          	csrr	a5,sstatus
    800083a8:	0027f793          	andi	a5,a5,2
    800083ac:	04079a63          	bnez	a5,80008400 <release+0xb8>
    800083b0:	07852783          	lw	a5,120(a0)
    800083b4:	02f05e63          	blez	a5,800083f0 <release+0xa8>
    800083b8:	fff7871b          	addiw	a4,a5,-1
    800083bc:	06e52c23          	sw	a4,120(a0)
    800083c0:	00071c63          	bnez	a4,800083d8 <release+0x90>
    800083c4:	07c52783          	lw	a5,124(a0)
    800083c8:	00078863          	beqz	a5,800083d8 <release+0x90>
    800083cc:	100027f3          	csrr	a5,sstatus
    800083d0:	0027e793          	ori	a5,a5,2
    800083d4:	10079073          	csrw	sstatus,a5
    800083d8:	01813083          	ld	ra,24(sp)
    800083dc:	01013403          	ld	s0,16(sp)
    800083e0:	00813483          	ld	s1,8(sp)
    800083e4:	00013903          	ld	s2,0(sp)
    800083e8:	02010113          	addi	sp,sp,32
    800083ec:	00008067          	ret
    800083f0:	00001517          	auipc	a0,0x1
    800083f4:	36050513          	addi	a0,a0,864 # 80009750 <digits+0x48>
    800083f8:	fffff097          	auipc	ra,0xfffff
    800083fc:	154080e7          	jalr	340(ra) # 8000754c <panic>
    80008400:	00001517          	auipc	a0,0x1
    80008404:	33850513          	addi	a0,a0,824 # 80009738 <digits+0x30>
    80008408:	fffff097          	auipc	ra,0xfffff
    8000840c:	144080e7          	jalr	324(ra) # 8000754c <panic>

0000000080008410 <holding>:
    80008410:	00052783          	lw	a5,0(a0)
    80008414:	00079663          	bnez	a5,80008420 <holding+0x10>
    80008418:	00000513          	li	a0,0
    8000841c:	00008067          	ret
    80008420:	fe010113          	addi	sp,sp,-32
    80008424:	00813823          	sd	s0,16(sp)
    80008428:	00913423          	sd	s1,8(sp)
    8000842c:	00113c23          	sd	ra,24(sp)
    80008430:	02010413          	addi	s0,sp,32
    80008434:	01053483          	ld	s1,16(a0)
    80008438:	ffffe097          	auipc	ra,0xffffe
    8000843c:	75c080e7          	jalr	1884(ra) # 80006b94 <mycpu>
    80008440:	01813083          	ld	ra,24(sp)
    80008444:	01013403          	ld	s0,16(sp)
    80008448:	40a48533          	sub	a0,s1,a0
    8000844c:	00153513          	seqz	a0,a0
    80008450:	00813483          	ld	s1,8(sp)
    80008454:	02010113          	addi	sp,sp,32
    80008458:	00008067          	ret

000000008000845c <push_off>:
    8000845c:	fe010113          	addi	sp,sp,-32
    80008460:	00813823          	sd	s0,16(sp)
    80008464:	00113c23          	sd	ra,24(sp)
    80008468:	00913423          	sd	s1,8(sp)
    8000846c:	02010413          	addi	s0,sp,32
    80008470:	100024f3          	csrr	s1,sstatus
    80008474:	100027f3          	csrr	a5,sstatus
    80008478:	ffd7f793          	andi	a5,a5,-3
    8000847c:	10079073          	csrw	sstatus,a5
    80008480:	ffffe097          	auipc	ra,0xffffe
    80008484:	714080e7          	jalr	1812(ra) # 80006b94 <mycpu>
    80008488:	07852783          	lw	a5,120(a0)
    8000848c:	02078663          	beqz	a5,800084b8 <push_off+0x5c>
    80008490:	ffffe097          	auipc	ra,0xffffe
    80008494:	704080e7          	jalr	1796(ra) # 80006b94 <mycpu>
    80008498:	07852783          	lw	a5,120(a0)
    8000849c:	01813083          	ld	ra,24(sp)
    800084a0:	01013403          	ld	s0,16(sp)
    800084a4:	0017879b          	addiw	a5,a5,1
    800084a8:	06f52c23          	sw	a5,120(a0)
    800084ac:	00813483          	ld	s1,8(sp)
    800084b0:	02010113          	addi	sp,sp,32
    800084b4:	00008067          	ret
    800084b8:	0014d493          	srli	s1,s1,0x1
    800084bc:	ffffe097          	auipc	ra,0xffffe
    800084c0:	6d8080e7          	jalr	1752(ra) # 80006b94 <mycpu>
    800084c4:	0014f493          	andi	s1,s1,1
    800084c8:	06952e23          	sw	s1,124(a0)
    800084cc:	fc5ff06f          	j	80008490 <push_off+0x34>

00000000800084d0 <pop_off>:
    800084d0:	ff010113          	addi	sp,sp,-16
    800084d4:	00813023          	sd	s0,0(sp)
    800084d8:	00113423          	sd	ra,8(sp)
    800084dc:	01010413          	addi	s0,sp,16
    800084e0:	ffffe097          	auipc	ra,0xffffe
    800084e4:	6b4080e7          	jalr	1716(ra) # 80006b94 <mycpu>
    800084e8:	100027f3          	csrr	a5,sstatus
    800084ec:	0027f793          	andi	a5,a5,2
    800084f0:	04079663          	bnez	a5,8000853c <pop_off+0x6c>
    800084f4:	07852783          	lw	a5,120(a0)
    800084f8:	02f05a63          	blez	a5,8000852c <pop_off+0x5c>
    800084fc:	fff7871b          	addiw	a4,a5,-1
    80008500:	06e52c23          	sw	a4,120(a0)
    80008504:	00071c63          	bnez	a4,8000851c <pop_off+0x4c>
    80008508:	07c52783          	lw	a5,124(a0)
    8000850c:	00078863          	beqz	a5,8000851c <pop_off+0x4c>
    80008510:	100027f3          	csrr	a5,sstatus
    80008514:	0027e793          	ori	a5,a5,2
    80008518:	10079073          	csrw	sstatus,a5
    8000851c:	00813083          	ld	ra,8(sp)
    80008520:	00013403          	ld	s0,0(sp)
    80008524:	01010113          	addi	sp,sp,16
    80008528:	00008067          	ret
    8000852c:	00001517          	auipc	a0,0x1
    80008530:	22450513          	addi	a0,a0,548 # 80009750 <digits+0x48>
    80008534:	fffff097          	auipc	ra,0xfffff
    80008538:	018080e7          	jalr	24(ra) # 8000754c <panic>
    8000853c:	00001517          	auipc	a0,0x1
    80008540:	1fc50513          	addi	a0,a0,508 # 80009738 <digits+0x30>
    80008544:	fffff097          	auipc	ra,0xfffff
    80008548:	008080e7          	jalr	8(ra) # 8000754c <panic>

000000008000854c <push_on>:
    8000854c:	fe010113          	addi	sp,sp,-32
    80008550:	00813823          	sd	s0,16(sp)
    80008554:	00113c23          	sd	ra,24(sp)
    80008558:	00913423          	sd	s1,8(sp)
    8000855c:	02010413          	addi	s0,sp,32
    80008560:	100024f3          	csrr	s1,sstatus
    80008564:	100027f3          	csrr	a5,sstatus
    80008568:	0027e793          	ori	a5,a5,2
    8000856c:	10079073          	csrw	sstatus,a5
    80008570:	ffffe097          	auipc	ra,0xffffe
    80008574:	624080e7          	jalr	1572(ra) # 80006b94 <mycpu>
    80008578:	07852783          	lw	a5,120(a0)
    8000857c:	02078663          	beqz	a5,800085a8 <push_on+0x5c>
    80008580:	ffffe097          	auipc	ra,0xffffe
    80008584:	614080e7          	jalr	1556(ra) # 80006b94 <mycpu>
    80008588:	07852783          	lw	a5,120(a0)
    8000858c:	01813083          	ld	ra,24(sp)
    80008590:	01013403          	ld	s0,16(sp)
    80008594:	0017879b          	addiw	a5,a5,1
    80008598:	06f52c23          	sw	a5,120(a0)
    8000859c:	00813483          	ld	s1,8(sp)
    800085a0:	02010113          	addi	sp,sp,32
    800085a4:	00008067          	ret
    800085a8:	0014d493          	srli	s1,s1,0x1
    800085ac:	ffffe097          	auipc	ra,0xffffe
    800085b0:	5e8080e7          	jalr	1512(ra) # 80006b94 <mycpu>
    800085b4:	0014f493          	andi	s1,s1,1
    800085b8:	06952e23          	sw	s1,124(a0)
    800085bc:	fc5ff06f          	j	80008580 <push_on+0x34>

00000000800085c0 <pop_on>:
    800085c0:	ff010113          	addi	sp,sp,-16
    800085c4:	00813023          	sd	s0,0(sp)
    800085c8:	00113423          	sd	ra,8(sp)
    800085cc:	01010413          	addi	s0,sp,16
    800085d0:	ffffe097          	auipc	ra,0xffffe
    800085d4:	5c4080e7          	jalr	1476(ra) # 80006b94 <mycpu>
    800085d8:	100027f3          	csrr	a5,sstatus
    800085dc:	0027f793          	andi	a5,a5,2
    800085e0:	04078463          	beqz	a5,80008628 <pop_on+0x68>
    800085e4:	07852783          	lw	a5,120(a0)
    800085e8:	02f05863          	blez	a5,80008618 <pop_on+0x58>
    800085ec:	fff7879b          	addiw	a5,a5,-1
    800085f0:	06f52c23          	sw	a5,120(a0)
    800085f4:	07853783          	ld	a5,120(a0)
    800085f8:	00079863          	bnez	a5,80008608 <pop_on+0x48>
    800085fc:	100027f3          	csrr	a5,sstatus
    80008600:	ffd7f793          	andi	a5,a5,-3
    80008604:	10079073          	csrw	sstatus,a5
    80008608:	00813083          	ld	ra,8(sp)
    8000860c:	00013403          	ld	s0,0(sp)
    80008610:	01010113          	addi	sp,sp,16
    80008614:	00008067          	ret
    80008618:	00001517          	auipc	a0,0x1
    8000861c:	16050513          	addi	a0,a0,352 # 80009778 <digits+0x70>
    80008620:	fffff097          	auipc	ra,0xfffff
    80008624:	f2c080e7          	jalr	-212(ra) # 8000754c <panic>
    80008628:	00001517          	auipc	a0,0x1
    8000862c:	13050513          	addi	a0,a0,304 # 80009758 <digits+0x50>
    80008630:	fffff097          	auipc	ra,0xfffff
    80008634:	f1c080e7          	jalr	-228(ra) # 8000754c <panic>

0000000080008638 <__memset>:
    80008638:	ff010113          	addi	sp,sp,-16
    8000863c:	00813423          	sd	s0,8(sp)
    80008640:	01010413          	addi	s0,sp,16
    80008644:	1a060e63          	beqz	a2,80008800 <__memset+0x1c8>
    80008648:	40a007b3          	neg	a5,a0
    8000864c:	0077f793          	andi	a5,a5,7
    80008650:	00778693          	addi	a3,a5,7
    80008654:	00b00813          	li	a6,11
    80008658:	0ff5f593          	andi	a1,a1,255
    8000865c:	fff6071b          	addiw	a4,a2,-1
    80008660:	1b06e663          	bltu	a3,a6,8000880c <__memset+0x1d4>
    80008664:	1cd76463          	bltu	a4,a3,8000882c <__memset+0x1f4>
    80008668:	1a078e63          	beqz	a5,80008824 <__memset+0x1ec>
    8000866c:	00b50023          	sb	a1,0(a0)
    80008670:	00100713          	li	a4,1
    80008674:	1ae78463          	beq	a5,a4,8000881c <__memset+0x1e4>
    80008678:	00b500a3          	sb	a1,1(a0)
    8000867c:	00200713          	li	a4,2
    80008680:	1ae78a63          	beq	a5,a4,80008834 <__memset+0x1fc>
    80008684:	00b50123          	sb	a1,2(a0)
    80008688:	00300713          	li	a4,3
    8000868c:	18e78463          	beq	a5,a4,80008814 <__memset+0x1dc>
    80008690:	00b501a3          	sb	a1,3(a0)
    80008694:	00400713          	li	a4,4
    80008698:	1ae78263          	beq	a5,a4,8000883c <__memset+0x204>
    8000869c:	00b50223          	sb	a1,4(a0)
    800086a0:	00500713          	li	a4,5
    800086a4:	1ae78063          	beq	a5,a4,80008844 <__memset+0x20c>
    800086a8:	00b502a3          	sb	a1,5(a0)
    800086ac:	00700713          	li	a4,7
    800086b0:	18e79e63          	bne	a5,a4,8000884c <__memset+0x214>
    800086b4:	00b50323          	sb	a1,6(a0)
    800086b8:	00700e93          	li	t4,7
    800086bc:	00859713          	slli	a4,a1,0x8
    800086c0:	00e5e733          	or	a4,a1,a4
    800086c4:	01059e13          	slli	t3,a1,0x10
    800086c8:	01c76e33          	or	t3,a4,t3
    800086cc:	01859313          	slli	t1,a1,0x18
    800086d0:	006e6333          	or	t1,t3,t1
    800086d4:	02059893          	slli	a7,a1,0x20
    800086d8:	40f60e3b          	subw	t3,a2,a5
    800086dc:	011368b3          	or	a7,t1,a7
    800086e0:	02859813          	slli	a6,a1,0x28
    800086e4:	0108e833          	or	a6,a7,a6
    800086e8:	03059693          	slli	a3,a1,0x30
    800086ec:	003e589b          	srliw	a7,t3,0x3
    800086f0:	00d866b3          	or	a3,a6,a3
    800086f4:	03859713          	slli	a4,a1,0x38
    800086f8:	00389813          	slli	a6,a7,0x3
    800086fc:	00f507b3          	add	a5,a0,a5
    80008700:	00e6e733          	or	a4,a3,a4
    80008704:	000e089b          	sext.w	a7,t3
    80008708:	00f806b3          	add	a3,a6,a5
    8000870c:	00e7b023          	sd	a4,0(a5)
    80008710:	00878793          	addi	a5,a5,8
    80008714:	fed79ce3          	bne	a5,a3,8000870c <__memset+0xd4>
    80008718:	ff8e7793          	andi	a5,t3,-8
    8000871c:	0007871b          	sext.w	a4,a5
    80008720:	01d787bb          	addw	a5,a5,t4
    80008724:	0ce88e63          	beq	a7,a4,80008800 <__memset+0x1c8>
    80008728:	00f50733          	add	a4,a0,a5
    8000872c:	00b70023          	sb	a1,0(a4)
    80008730:	0017871b          	addiw	a4,a5,1
    80008734:	0cc77663          	bgeu	a4,a2,80008800 <__memset+0x1c8>
    80008738:	00e50733          	add	a4,a0,a4
    8000873c:	00b70023          	sb	a1,0(a4)
    80008740:	0027871b          	addiw	a4,a5,2
    80008744:	0ac77e63          	bgeu	a4,a2,80008800 <__memset+0x1c8>
    80008748:	00e50733          	add	a4,a0,a4
    8000874c:	00b70023          	sb	a1,0(a4)
    80008750:	0037871b          	addiw	a4,a5,3
    80008754:	0ac77663          	bgeu	a4,a2,80008800 <__memset+0x1c8>
    80008758:	00e50733          	add	a4,a0,a4
    8000875c:	00b70023          	sb	a1,0(a4)
    80008760:	0047871b          	addiw	a4,a5,4
    80008764:	08c77e63          	bgeu	a4,a2,80008800 <__memset+0x1c8>
    80008768:	00e50733          	add	a4,a0,a4
    8000876c:	00b70023          	sb	a1,0(a4)
    80008770:	0057871b          	addiw	a4,a5,5
    80008774:	08c77663          	bgeu	a4,a2,80008800 <__memset+0x1c8>
    80008778:	00e50733          	add	a4,a0,a4
    8000877c:	00b70023          	sb	a1,0(a4)
    80008780:	0067871b          	addiw	a4,a5,6
    80008784:	06c77e63          	bgeu	a4,a2,80008800 <__memset+0x1c8>
    80008788:	00e50733          	add	a4,a0,a4
    8000878c:	00b70023          	sb	a1,0(a4)
    80008790:	0077871b          	addiw	a4,a5,7
    80008794:	06c77663          	bgeu	a4,a2,80008800 <__memset+0x1c8>
    80008798:	00e50733          	add	a4,a0,a4
    8000879c:	00b70023          	sb	a1,0(a4)
    800087a0:	0087871b          	addiw	a4,a5,8
    800087a4:	04c77e63          	bgeu	a4,a2,80008800 <__memset+0x1c8>
    800087a8:	00e50733          	add	a4,a0,a4
    800087ac:	00b70023          	sb	a1,0(a4)
    800087b0:	0097871b          	addiw	a4,a5,9
    800087b4:	04c77663          	bgeu	a4,a2,80008800 <__memset+0x1c8>
    800087b8:	00e50733          	add	a4,a0,a4
    800087bc:	00b70023          	sb	a1,0(a4)
    800087c0:	00a7871b          	addiw	a4,a5,10
    800087c4:	02c77e63          	bgeu	a4,a2,80008800 <__memset+0x1c8>
    800087c8:	00e50733          	add	a4,a0,a4
    800087cc:	00b70023          	sb	a1,0(a4)
    800087d0:	00b7871b          	addiw	a4,a5,11
    800087d4:	02c77663          	bgeu	a4,a2,80008800 <__memset+0x1c8>
    800087d8:	00e50733          	add	a4,a0,a4
    800087dc:	00b70023          	sb	a1,0(a4)
    800087e0:	00c7871b          	addiw	a4,a5,12
    800087e4:	00c77e63          	bgeu	a4,a2,80008800 <__memset+0x1c8>
    800087e8:	00e50733          	add	a4,a0,a4
    800087ec:	00b70023          	sb	a1,0(a4)
    800087f0:	00d7879b          	addiw	a5,a5,13
    800087f4:	00c7f663          	bgeu	a5,a2,80008800 <__memset+0x1c8>
    800087f8:	00f507b3          	add	a5,a0,a5
    800087fc:	00b78023          	sb	a1,0(a5)
    80008800:	00813403          	ld	s0,8(sp)
    80008804:	01010113          	addi	sp,sp,16
    80008808:	00008067          	ret
    8000880c:	00b00693          	li	a3,11
    80008810:	e55ff06f          	j	80008664 <__memset+0x2c>
    80008814:	00300e93          	li	t4,3
    80008818:	ea5ff06f          	j	800086bc <__memset+0x84>
    8000881c:	00100e93          	li	t4,1
    80008820:	e9dff06f          	j	800086bc <__memset+0x84>
    80008824:	00000e93          	li	t4,0
    80008828:	e95ff06f          	j	800086bc <__memset+0x84>
    8000882c:	00000793          	li	a5,0
    80008830:	ef9ff06f          	j	80008728 <__memset+0xf0>
    80008834:	00200e93          	li	t4,2
    80008838:	e85ff06f          	j	800086bc <__memset+0x84>
    8000883c:	00400e93          	li	t4,4
    80008840:	e7dff06f          	j	800086bc <__memset+0x84>
    80008844:	00500e93          	li	t4,5
    80008848:	e75ff06f          	j	800086bc <__memset+0x84>
    8000884c:	00600e93          	li	t4,6
    80008850:	e6dff06f          	j	800086bc <__memset+0x84>

0000000080008854 <__memmove>:
    80008854:	ff010113          	addi	sp,sp,-16
    80008858:	00813423          	sd	s0,8(sp)
    8000885c:	01010413          	addi	s0,sp,16
    80008860:	0e060863          	beqz	a2,80008950 <__memmove+0xfc>
    80008864:	fff6069b          	addiw	a3,a2,-1
    80008868:	0006881b          	sext.w	a6,a3
    8000886c:	0ea5e863          	bltu	a1,a0,8000895c <__memmove+0x108>
    80008870:	00758713          	addi	a4,a1,7
    80008874:	00a5e7b3          	or	a5,a1,a0
    80008878:	40a70733          	sub	a4,a4,a0
    8000887c:	0077f793          	andi	a5,a5,7
    80008880:	00f73713          	sltiu	a4,a4,15
    80008884:	00174713          	xori	a4,a4,1
    80008888:	0017b793          	seqz	a5,a5
    8000888c:	00e7f7b3          	and	a5,a5,a4
    80008890:	10078863          	beqz	a5,800089a0 <__memmove+0x14c>
    80008894:	00900793          	li	a5,9
    80008898:	1107f463          	bgeu	a5,a6,800089a0 <__memmove+0x14c>
    8000889c:	0036581b          	srliw	a6,a2,0x3
    800088a0:	fff8081b          	addiw	a6,a6,-1
    800088a4:	02081813          	slli	a6,a6,0x20
    800088a8:	01d85893          	srli	a7,a6,0x1d
    800088ac:	00858813          	addi	a6,a1,8
    800088b0:	00058793          	mv	a5,a1
    800088b4:	00050713          	mv	a4,a0
    800088b8:	01088833          	add	a6,a7,a6
    800088bc:	0007b883          	ld	a7,0(a5)
    800088c0:	00878793          	addi	a5,a5,8
    800088c4:	00870713          	addi	a4,a4,8
    800088c8:	ff173c23          	sd	a7,-8(a4)
    800088cc:	ff0798e3          	bne	a5,a6,800088bc <__memmove+0x68>
    800088d0:	ff867713          	andi	a4,a2,-8
    800088d4:	02071793          	slli	a5,a4,0x20
    800088d8:	0207d793          	srli	a5,a5,0x20
    800088dc:	00f585b3          	add	a1,a1,a5
    800088e0:	40e686bb          	subw	a3,a3,a4
    800088e4:	00f507b3          	add	a5,a0,a5
    800088e8:	06e60463          	beq	a2,a4,80008950 <__memmove+0xfc>
    800088ec:	0005c703          	lbu	a4,0(a1)
    800088f0:	00e78023          	sb	a4,0(a5)
    800088f4:	04068e63          	beqz	a3,80008950 <__memmove+0xfc>
    800088f8:	0015c603          	lbu	a2,1(a1)
    800088fc:	00100713          	li	a4,1
    80008900:	00c780a3          	sb	a2,1(a5)
    80008904:	04e68663          	beq	a3,a4,80008950 <__memmove+0xfc>
    80008908:	0025c603          	lbu	a2,2(a1)
    8000890c:	00200713          	li	a4,2
    80008910:	00c78123          	sb	a2,2(a5)
    80008914:	02e68e63          	beq	a3,a4,80008950 <__memmove+0xfc>
    80008918:	0035c603          	lbu	a2,3(a1)
    8000891c:	00300713          	li	a4,3
    80008920:	00c781a3          	sb	a2,3(a5)
    80008924:	02e68663          	beq	a3,a4,80008950 <__memmove+0xfc>
    80008928:	0045c603          	lbu	a2,4(a1)
    8000892c:	00400713          	li	a4,4
    80008930:	00c78223          	sb	a2,4(a5)
    80008934:	00e68e63          	beq	a3,a4,80008950 <__memmove+0xfc>
    80008938:	0055c603          	lbu	a2,5(a1)
    8000893c:	00500713          	li	a4,5
    80008940:	00c782a3          	sb	a2,5(a5)
    80008944:	00e68663          	beq	a3,a4,80008950 <__memmove+0xfc>
    80008948:	0065c703          	lbu	a4,6(a1)
    8000894c:	00e78323          	sb	a4,6(a5)
    80008950:	00813403          	ld	s0,8(sp)
    80008954:	01010113          	addi	sp,sp,16
    80008958:	00008067          	ret
    8000895c:	02061713          	slli	a4,a2,0x20
    80008960:	02075713          	srli	a4,a4,0x20
    80008964:	00e587b3          	add	a5,a1,a4
    80008968:	f0f574e3          	bgeu	a0,a5,80008870 <__memmove+0x1c>
    8000896c:	02069613          	slli	a2,a3,0x20
    80008970:	02065613          	srli	a2,a2,0x20
    80008974:	fff64613          	not	a2,a2
    80008978:	00e50733          	add	a4,a0,a4
    8000897c:	00c78633          	add	a2,a5,a2
    80008980:	fff7c683          	lbu	a3,-1(a5)
    80008984:	fff78793          	addi	a5,a5,-1
    80008988:	fff70713          	addi	a4,a4,-1
    8000898c:	00d70023          	sb	a3,0(a4)
    80008990:	fec798e3          	bne	a5,a2,80008980 <__memmove+0x12c>
    80008994:	00813403          	ld	s0,8(sp)
    80008998:	01010113          	addi	sp,sp,16
    8000899c:	00008067          	ret
    800089a0:	02069713          	slli	a4,a3,0x20
    800089a4:	02075713          	srli	a4,a4,0x20
    800089a8:	00170713          	addi	a4,a4,1
    800089ac:	00e50733          	add	a4,a0,a4
    800089b0:	00050793          	mv	a5,a0
    800089b4:	0005c683          	lbu	a3,0(a1)
    800089b8:	00178793          	addi	a5,a5,1
    800089bc:	00158593          	addi	a1,a1,1
    800089c0:	fed78fa3          	sb	a3,-1(a5)
    800089c4:	fee798e3          	bne	a5,a4,800089b4 <__memmove+0x160>
    800089c8:	f89ff06f          	j	80008950 <__memmove+0xfc>
	...
