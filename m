Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759260;
	b=B8aeBP76/Wt1JFYGVw9t4UbvExmiSEl/LGSXmw+sbCa6Z2Jg+pvNBXkH5j8cV0L2DAfc
	 rHBIvTKR86YRb2nF715IDOvTyjCrhA8Ev8IOB+GVdMxWP5oMAL9z4QvVrQrLGHve2cOE/
	 Gy813kcfsAwugJM3F3f+g3UrAOYEARar2WOKJkGxwPGOR4KeaAysk1ICUC8NSQD2oZiK8
	 P9gn8PXAl5O+Db6UcpWBlygs0t/IXUbuCoIKmLBv+WzU1nF8otX+sMf2kvalp5HvmoJ9/
	 qSOWlVhkMCd0Si/HPx24bACewFm9JyuRNWYFs3MbLt6pKeiEU0w2EujKb6GLklfFvlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=cZVI33EFByyeO1vv57uCt0BpSYZ+KzlZUltHosWDU9A=;
	b=DGXlcsqWWHP2k42ztWPcuazYahjc2QJrBTnzn/LLOx2uLCI5NzJVSVMq/DuRcEefhgSt
	 QU9o0SEa12yz5kOksU+N8amviVIHaKmd5BNpqYZ0sW8KnV6NoFv+Nc4ggr2Np/V1rHqSg
	 budTK5Mkr9KCa7ynlD9gmfvKMgerIC3lBfNrp+N3575j5ygf2mAjrLTVuXjqMRSUhE28m
	 gPw9X3Id3djSF3n1/qAxV0cKbDQ0ww2QdGCsFFmmjnSdoZLkfrEv8Z/LaD1LKSkR7VNxi
	 q7kXe9GiRHOzkxQi+VLytQ4ogJ1TyYc0BvBbtUcg0LqZgmes/VaHkSXxZKsOfXvpLDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=S+2emWN3;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE24606A31D
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 19:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CE24606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=S+2emWN3
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f046b0adc0so1611845ad.1
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 11:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796759259; x=1797364059; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cZVI33EFByyeO1vv57uCt0BpSYZ+KzlZUltHosWDU9A=;
        b=S+2emWN3k8W33DepBYmbeujpDotZnmHixRhg46whGhJXL+3R90B+TepQfGjq5p+j61
         6belxTW3W0a/dhN1St6IM3sGOqPdsnZzcbASgrre+J+4T1TYfCGKkw2Ayehz23Ts4jeq
         9TfA0LU8wiNmmvaYemQVS0CUPNAVRHA0vdBm6wTwa57Yigrjc4lTrnHuyIIFDybd+SoW
         DfK0ZtVxJ/8rvjFp43jcNwKrph865sl16yS7YZ/aWfA3an4O7xdMm0LvchHgYUAiRWt6
         2zUVAZ2UGnCA6YK+4Ubbp5YirhlJ0wlHvSijGvXw4nYcNwkY6tMFY19eM1SYhgEXBqUQ
         xf0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759259; x=1797364059;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cZVI33EFByyeO1vv57uCt0BpSYZ+KzlZUltHosWDU9A=;
        b=KLPOJFqht3CyWZYq6CNkDJoWF5Hr4KySk9WHfOf8P8MON0/FthOy37KHS9ua2URFbB
         LVFmLhjk1B9q6oa4GLltYwkyQYESeYa5yESNF3LMCWxtejgxQ4PPzPnDwG9MTlqiofsB
         4ceNrAgR7l6O5YZuV1tN9TwjZmBOIU8Sv8q942L7Cu9jw+WYlmWmorPnZZ9SRcvloGGa
         NaZHzoBWr98wXU9AMHsjegYxDVAtNgLBmY4sjLzrehQk98cAbNrvP6lxc2+Jj5B6L0uL
         ufpxB7q/VaJfRTHZeugKLQR6tvMaVN2E3LWIkRlwJjVKoSWCwbta220aGDZNL4MRwkfY
         sl6Q==
X-Forwarded-Encrypted: i=1; AL+hErHb6Gjgv52UcIXiE/9sm/N+jbrj4cGDQPJsPRBigN95NftgJgDPKIHlW6+1MEm5bSfrnmw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8L//S/4Jg8dlUHDGST43YZ7pSeBk2iYc4s6IpDPxDxqYeOHMB
	SW5kSlrwrTVo3AvyVglG559a3Qcus77XEO3CI6BXraPmIF3CIHh9WHA6nkRUGj4Hw3U=
X-Gm-Gg: AZFdTZdfuFz/fvVc9PoH8ItYKeZhOmdSNKG88lwbvXWIVfG8NmR0ejO5JhTBzTMN+9q
	15uT0+fMy4hdOshLYTedQ2x+amQQWo19xaiJEBboVOQmHBaLrE0UlxT5yjyXrtv/AGUCavZoEtg
	iUZGM2fMfYqV2rtuVQW7opD7djsP3B5zMjK5KB+KdZq6lfAtpAH2x/o6BAVOVH2jjmL+K+TC20F
	FDECcrrQgAkSQ+HkDIYNVWy8rApOtF3At1gsppToZDNwk/5XSYCNnFiLdOSUs3elmMYzaOjZWiu
	cZPZMT7vy50XlpLGd9WxechXVTIeo1GniYpOhHYHHIWOja5bS8vX76YyqbqkR0SCIpY/B82PiKj
	b3kEMOnHO75U/hkfp0fHLlhX//xpU01rIcGDrEaYHC+nJ5ZO5rYpfdPTMjW/NVuslitD24KZEsl
	OXGbZRFOnRjkUWIBxrKXp6mbnqqW800WylitU67O2umKM1QJAR/+jolX5grK4UAbOipKW1Dk29Y
	37v6SbBEHXAuugG2z1rbmFBuIXVnegmcKz6qEuLzjaHWg5Qp3BiTHp5R8YitImrSWUzgi3AnKIk
	y91YXBAJYey4paR9j6wPWUiEMWdvJdZxsKaapW75N7T2pjWWqMpL
X-Received: by 2002:a17:903:324d:b0:2ed:1350:59ff with SMTP id d9443c01a7336-2f42c34fcd5mr2954925ad.3.1796759259293;
        Tue, 08 Dec 2026 11:47:39 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:3cc0:305:3786:f7bb])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3ddc8fsm1262935ad.48.2026.12.08.11.47.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:47:38 -0800 (PST)
Date: Tue, 8 Dec 2026 13:47:35 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Gavin Shan <gshan@redhat.com>
Cc: berrange@redhat.com, kchamart@redhat.com,
	pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
	mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com,
	eblake@redhat.com, armbru@redhat.com, lorenzo.pieralisi@linaro.org,
	enju.kohei@fujitsu.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: Re: [RFC v4 00/24] Add Realm support to QEMU-VMM
Message-ID: <axhe13DE5ZPpg409@p14s>
References: <20260903193611.1058589-1-mathieu.poirier@linaro.org>
 <7dea93a6-b119-4882-9c56-557a372b646a@redhat.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7dea93a6-b119-4882-9c56-557a372b646a@redhat.com>

On Mon, Sep 21, 2026 at 02:05:19PM +1000, Gavin Shan wrote:
> Hi Mathieu,
> 
> On 9/4/26 5:35 AM, Mathieu Poirier wrote:
> > This patchset provides minimal functionality to start a Realm VM
> > from an Arm RME capable host using the following command line:
> > 
> > qemu-system-aarch64 \
> >   -M confidential-guest-support=rme0,memory-backend=ram0 \
> >   -object rme-guest,id=rme0,convert-in-place=on \
> >   -object memory-backend-guest-memfd,id=ram0,size=1G,share=on \
> >   -cpu host -M virt -enable-kvm -M gic-version=3,its=on -nodefaults ..
> > 
> > It is a refactoring of Jean-Philippe Brucker's initial work dating from a while
> > back.  It is compatible with Steven Price's v16 revision [1] of his work adding
> > CCA support to KVM.
> > 
> > This revision is based on Michael Roth's work on guest memfd in-place memory
> > conversion [2], rebased to QEMU master.  I left out the AMD specific changes
> > from Michael's work because I can't test the result.  Other than the
> > modications to the linux headers, this series is identical to V3.
> > 
> > It was tested on the QEMU SBSA machine.  For convenience, a repository is hosted
> > here [3], along with the TF-A [4] and RMM [5] for the SBSA machine (compatible
> > with Steven's v16 patchset).  The Repository for the kernel [6] is also
> > available.  Note that for the latter, defines for
> > KVM_CAP_GUEST_MEMFD_MEMORY_ATTRIBUTES and KVM_CAP_ARM_RMI have been modified to
> > follow QEMU master.
> > 
> > Instructions to compile and run the entire stack can be found here [7].
> > 
> > Device Assignment is not included.
> > 
> > Thanks,
> > Mathieu
> > 
> > [1]. https://lore.kernel.org/kvm/20260803134403.80630-1-steven.price@arm.com/
> > [2]. https://lore.kernel.org/kvm/20260528000416.8161-1-michael.roth@amd.com/
> > [3]. https://gitlab.com/Linaro/cca-public/qemu/-/tree/upstream-v4?ref_type=heads
> > [4]. https://gitlab.com/Linaro/cca-public/tf-a/trusted-firmware-a/-/tree/cca/v13?ref_type=heads
> > [5]. https://gitlab.com/Linaro/cca-public/rmm/-/tree/cca/v16?ref_type=heads
> > [6]. https://gitlab.com/Linaro/cca-public/linux/-/tree/upstream-v4?ref_type=heads
> > [7]. https://gitlab.com/Linaro/cca-public/build-instructions
> > 
> 
> Give this series and (v19) arm/cca host series [1] a try, and found the following
> issues. I'm sharing the found issues that I need take chance to look at them
> closely in future.
> 
> [1] https://git.gitlab.arm.com/linux-arm/linux-cca.git  (branch: cca/cca-host/kvm-v19/integration)
> 
> Note that the host is emulated using qemu (TCG mode) via 'virt' platform, using
> the following command lines
> 
> laptop$ /home/gshan/sandbox/cca/host/qemu/build/qemu-system-aarch64                 \
>         -M virt,virtualization=on,secure=on,gic-version=3,acpi=off                  \
>         -cpu max,x-rme=on -m 4G -smp 8                                              \
>         -serial mon:stdio -monitor none -nographic -nodefaults                      \
>         -bios /home/gshan/sandbox/cca/host/tf-a/flash.bin                           \
>         -kernel /home/gshan/sandbox/cca/host/linux/arch/arm64/boot/Image            \
>         -initrd /home/gshan/sandbox/cca/host/buildroot/output/images/rootfs.cpio.xz \
>         -append kvm-arm.mode=rmm                                                    \
>         -device pcie-root-port,bus=pcie.0,chassis=1,id=pcie.1                       \
>         -device pcie-root-port,bus=pcie.0,chassis=2,id=pcie.2                       \
>         -device pcie-root-port,bus=pcie.0,chassis=3,id=pcie.3                       \
>         -device pcie-root-port,bus=pcie.0,chassis=4,id=pcie.4                       \
>         -device virtio-9p-device,fsdev=shr0,mount_tag=shr0                          \
>         -fsdev local,security_model=none,path=/home/gshan/sandbox/cca/guest,id=shr0 \
>         -netdev tap,id=tap1,script=/etc/qemu-ifup,downscript=/etc/qemu-ifdown       \
>         -device virtio-net-pci,bus=pcie.2,netdev=tap1,mac=b8:3f:d2:1d:3e:80
> 
> The realm VM is started using the following command lines.
> 
> host$ qemu-system-aarch64 -enable-kvm -object rme-guest,id=rme0,convert-in-place=on \
>       -machine virt,gic-version=3,confidential-guest-support=rme0 -m 2G -cpu host   \
>       -smp maxcpus=4,cpus=4,sockets=1,clusters=1,cores=2,threads=2                  \
>       -object memory-backend-guest-memfd,id=mem0,size=2G,share=on                   \
>       -numa node,nodeid=0,cpus=0-3,memdev=mem0                                      \
>       -serial mon:stdio -monitor none -nographic -nodefaults                        \
>       -kernel /mnt/linux/arch/arm64/boot/Image                                      \
>       -initrd /mnt/buildroot/output/images/rootfs.cpio.xz                           \
>       -append earlycon=pl011,mmio,0x10009000000
> 
> Found issues
> ============
> 
> (1) qemu is terminiated on qmp command 'dump-guest-memory'
> 
> (qemu) dump-guest-memory -p "/tmp/mem" 0x40000000 0x10000000
> **
> ERROR:../system/memory_mapping.c:215:guest_phys_block_add_section: assertion failed: (predecessor->target_end <= target_start)
> Bail out! ERROR:../system/memory_mapping.c:215:guest_phys_block_add_section: assertion failed: (predecessor->target_end <= target_start)
> 
> (2) qemu emulation can't be stopped and resumed
> 
> (qemu) stop
> (qemu) cont
> Failed to set KVM_REG_ARM_TIMER_CNT
> 
> (3) qemu is terminiated on qmp command 'system_reset'
> 
> (qemu) system_reset
> cpus are not resettable, terminating
> 
> (4) 'reboot' from the guest doesn't work
> 
> root@guest:~# reboot
>    :
> Requesting system reboot
> [  123.264893] reboot: Restarting system
> qemu-system-aarch64: cpus are not resettable, terminating
> 

Hi,

I did a fair amount of research into rebooting a Realm.  The Realm lifecycle
described in the specification does not support transitionning back to
REALM_ACTIVE once it has entered REALM_SYSTEM_OFF [1].  From a QEMU-VMM
perspective there may be a way to destroy and rebuild the Realm when the exit
reason is KVM_EXIT_SYSTEM_EVENT but it would be hackish and amount to destroying
the current Realm and creating another one from the host's command line.  All
the context from the original Realm would be lost. 

Thanks,
Mathieu

[1]. Page 68 of DEN0137 2.0-bet4

> (5) Incompatible to virtio-iommu-pci. The realm guest doesn't boot up if a virtio-iommu-pci
>     device is specified in the command lines
> 
> host$ qemu-system-aarch64 -enable-kvm                                          \
> -object rme-guest,id=rme0,convert-in-place=on                                  \
> -machine virt,gic-version=3,confidential-guest-support=rme0                    \
> -m 2G -cpu host -smp maxcpus=4,cpus=4,sockets=1,clusters=1,cores=2,threads=2   \
> -object memory-backend-guest-memfd,id=mem0,size=2G,share=on                    \
> -numa node,nodeid=0,cpus=0-3,memdev=mem0                                       \
> -serial mon:stdio -monitor none -nographic -nodefaults                         \
> -kernel /mnt/linux/arch/arm64/boot/Image                                       \
> -initrd /mnt/buildroot/output/images/rootfs.cpio.xz                            \
> -append earlycon=pl011,mmio,0x10009000000                                      \
> -device pcie-root-port,bus=pcie.0,chassis=1,id=pcie.1                          \
> -device pcie-root-port,bus=pcie.0,chassis=2,id=pcie.2                          \
> -device virtio-iommu-pci,bus=pcie.0                                            \
> -drive file=/mnt/disk.qcow2,if=none,id=drive0                                  \
> -device virtio-blk-pci,id=virtblk0,bus=pcie.1,drive=drive0,num-queues=4        \
> -netdev tap,id=tap1,vhost=on,script=/etc/qemu-ifup,downscript=/etc/qemu-ifdown \
> -device virtio-net-pci,bus=pcie.2,netdev=tap1,mac=b8:3f:d2:1d:3e:c0
>      :
> [    0.000000] Booting Linux on physical CPU 0x0000000000 [0x000f0510]
> [    0.000000] Linux version 7.2.0-rc5-gavin-gf5098b6bae76 (gshan@nvidia-grace-hopper-01.khw.eng.bos2.dc.redhat.com) (gcc (GCC) 14.3.1 20251022 (Red Hat 14.3.1-4), GNU ld version 2.41-65.el10) #47 SMP PREEMPT Mon Jul 27 02:29:03 EDT 2026
> [    0.000000] KASLR enabled
> [    0.000000] Machine model: linux,dummy-virt
> [    0.000000] earlycon: pl11 at MMIO 0x0000010009000000 (options '')
> [    0.000000] printk: legacy bootconsole [pl11] enabled
> [    0.000000] efi: UEFI not found.
> [    0.000000] OF: reserved mem: Reserved memory: No reserved-memory node in the DT
> [    0.000000] NODE_DATA(0) allocated [mem 0xbfbecb00-0xbfbf09bf]
> [    0.000000] psci: probing for conduit method from DT.
> [    0.000000] psci: PSCIv1.1 detected in firmware.
> [    0.000000] psci: Using standard PSCI v0.2 function IDs
> [    0.000000] psci: MIGRATE_INFO_TYPE not supported.
> [    0.000000] psci: SMC Calling Convention v1.2
> [    0.000000] RME: Using RSI version 1.0
> [    0.000000] Zone ranges:
> [    0.000000]   DMA      [mem 0x0000000040000000-0x00000000bfffffff]
> [    0.000000]   DMA32    empty
> [    0.000000]   Normal   empty
> [    0.000000] Movable zone start for each node
>      :
> [    6.664423] Serial: AMBA PL011 UART driver
> [    7.151312] 9000000.pl011: ttyAMA0 at MMIO 0x9000000 (irq = 13, base_baud = 0) is a PL011 rev1
> [    7.213181] printk: console [ttyAMA0] enabled
> [    8.536454] HugeTLB: registered 1.00 Gi
> <...The realm guest stops here, no output since then...>
> 
> Thanks,
> Gavin
> 
