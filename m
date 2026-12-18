Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797612536;
	b=qsmX526dRT2b/lvyN/iB5UDUdRVTTmqVruBltnuMdIW5I7x7JzOW7ThccwMTwgrKu6T7
	 JYxGgdgwTqhoCxp+3JJI1GxI2i4zIGDfqtqSdRqbTaFmi17CmRULdXjz/2L/N5/lfygHx
	 kWYdgdA3a1Y4ugcFzMGxYbPZiHl7CUOJpHl2XXY9F2KxvcdVDgG14uvgy5GH5WNLRIGbd
	 GRwhqwgTTozdnvrh+KYBFfZRkvBRruGGf29HlQz+XtEHWCdz3AAB5xfinyf+TRoXx5WuN
	 vNj2RDoiygWslHK6EdGHA0y8/y/B+RAlSpCV1TI4rXb6wc3G58cj8+ey7/R9QsBoTnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612536;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=VDYNRqcWUAx3w6FWxtKslF6NJ0EC2Wd9fwV9sGHeE9c=;
	b=YIgQIu2b+iCtM+UYWzC6NWPcSWVM8Pkqkimg2N8xnqwZJVFovYrb8GHyk108SVqRIoXr
	 nAR5Bhw8H677Vs2nfcgQBC4WqS/fJXIHrvWMgUIgnBWb3jaxp7c2L8LZeKUjEwRdyHPwX
	 89V0D1Dwav+78XwFn2VIVaGvOUvr07ThvtbY+KEFd2cAI/13hi+JYVXpCAe67XRVRFJRu
	 So88a+a843DrDvYRVxlnvIiXw2bJ0RtE+YBF0wCIymZLQkuf84VVo44BRrjGJYATwg1O7
	 XUDDix7oR7PVX3BtBZpBWsXHpiQN7Fv2TF2ULs6D8+04wjtkpqXKAD0BYFh4TuhMzrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LP9XDRQm;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="b/iNZ12X";
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA24606A69B
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 16:48:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEA24606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LP9XDRQm;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=b/iNZ12X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797612533;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VDYNRqcWUAx3w6FWxtKslF6NJ0EC2Wd9fwV9sGHeE9c=;
	b=LP9XDRQm6Qm3jUfVvYfDfTZeEg4kpuUpWqhN3hpuPoxUkqtJMMZAxgkmROIODY9v/7SgqF
	4v0vkIUl/GXM/n5vVnMEfRQ7Jz6DUXTZJjnj6lH9oq9JBFSICEISYGtEECs4E2UkYKax6O
	4T08fEQuiaIsFAE4SnwQiPBzJlJnuJw=
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-230-Byqh4kORMAuKdNqxgUuF1g-1; Fri, 18 Dec 2026 16:48:50 +0000
X-MC-Unique: Byqh4kORMAuKdNqxgUuF1g-1
X-Mimecast-MFC-AGG-ID: Byqh4kORMAuKdNqxgUuF1g_1797612530
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1a5506329so5917585ad.0
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 08:48:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797612530; cv=none;
        d=google.com; s=arc-20260327;
        b=iac+nLjkWlwL7vrRgQvCAadv4Rsq3Jmido0vpXXC/qZAl6o/rJTBdR1cUCW6r5V6Ao
         hU4PIQb9u1PNpr0X3prpI6ecUK2hckrYzPZWKwLksZ2QED47d8XxqeoO1MHz0LrEcDoK
         ezxW1vX6KLL8cboeGyvBVbmaqaM+PuewgH5YPQMBzI/jKERlbJ416gkOpoZtiGnWWMZH
         Or3KkSs0CrtPOzkzya31kUbEftzjbApvIyJpBLdfY2EVr1JFcd84fKdcZKiTbUWmr8OP
         I7FRkY9GIXVCuOBWupQuxJe/qCSfI3s7ezr7mYfJwyn7qB8rH/SbO/zDNbpGXgTaU56z
         I+Nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VDYNRqcWUAx3w6FWxtKslF6NJ0EC2Wd9fwV9sGHeE9c=;
        fh=qaYm4b6GKYlZ0T3gtLZ7fjEfCEC8jMv5XzYe6fOhw1Y=;
        b=gHSSWaLgwXS/TeSwD+MrExwjjfKelNo+1pGLie7dbfX1faFdLGv2IU6YET4NbtZ+cI
         2aUcOkTDTnf8J6gXJCk/fy+AsTzhmVcjkjaNNonkrU4R7Ov3bhjSR/P+8lKmDY6OWVSW
         pisBjP4OQD6pPr9WVjRe7QWvVWEeT1Y2DiPw9nOxoRruMo92wlpTxL+NazxsbA0WAvnX
         ZobANG68no7CYOAZNDOISis4lnYl/Zwv7UHtjYSeUixS3CZI5yP14saIlgzI0rwVcODa
         ZBRSibHDE2P2vzVgSX5sSUVc+fUNtedF7gKZ22IcvLqZJL23ay+/ZyKgPv5o2L3Ox/6Y
         e55w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797612530; x=1798217330; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VDYNRqcWUAx3w6FWxtKslF6NJ0EC2Wd9fwV9sGHeE9c=;
        b=b/iNZ12XtP6hNSbdhHBNUOfn1az/yCA1YYFEXhwRfwaIqENuMCqybvVjw/pR77BxaO
         p5wJnCSW48cN/T23mJJNrKgwVRe6PToUhMQjAEqx9hDho4DMjLz1rdaY5VjVhpSSQVil
         fYXBj2A8jzc+MzJwRXUScz/4qednN29FM8LVLBlIUxOfULP6fGg5FuDxUH/jnqJV1vX5
         62AavRppTYY5VVvfXheUg4vAzHjbeCy8f3fxRtr5jC9qvYrkw0CKbeMsIMhK2owwxcZh
         inj0srjwit2/T6HsIHP9/QOBDlLFSbH7erFeJ6s/npczjWGPEwyYuNJmgYd51L3JH/Go
         BpSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612530; x=1798217330;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VDYNRqcWUAx3w6FWxtKslF6NJ0EC2Wd9fwV9sGHeE9c=;
        b=tVgIifl5/bebj6NRvW3QRMDvF0LFiMXDu/k1WVA++7aBBF0bklmeS5fyMaiHDkuMl1
         ulsmsK2fXWelwtkQ+hUHKNHcvtkOTjJQEVDLx5drsmV4DO8GShVq2iAIaK1PffVBMNae
         380Ho5CxBtxSbCT9W9M7+tXjhHO93Q8ct+m6IHNWbJTALQzlwlZ8OcCdJxpbbjWC2/fn
         CcBC317k60STYqwIT28W1IKUSucPCYWcrscii7Q8efR1hL9aophwpXFNnd1T8b1JaxDV
         zMG2jpBjrOVuKWTdgCGHB1lRTJjfGTL6h2SMqjJwU/l2yEmrw69ZHRix13EPFFz7M+K2
         9Qjg==
X-Gm-Message-State: AB4q+uH47qhU7E0bdJZq1RGxwghPdEM2EH+kAbrqYM7Fir/GseiHwOhk
	LpG1vNI/AIAk09sfLIL1iTe4OneXJCdqE5ACMxRVDd2SLH/G/1yKhFh2qP9TJIXOcYRtHbacabI
	Wf9nLjXyD75ZL63i9nYDh8+hQHJkebYbWx5IjGA8vXj4GIyyF8DqwcqV2ejW9jr0Ay7fXqjVlSo
	h3n4u5fft2Up4oc19XgoP3njKq2VtGC6Iy5TZY
X-Gm-Gg: AZFdTZc3fa1aQ1vOMQBhONwdnKaP0+mvUTKJXTDDF0xW1XhnXKQfU1C3rRAhMpVW2/o
	ouD8B0u7J8+M/CpwbH6jIbpIqeMfLxvI3hGANDto4UGlv1q31/1DpTYIgIdNobhoG3ZXRmPcenT
	ib11FTbQiuCMlL2RAaZS9QhozEvn5fu5aq37k5o47w3bvlp6F4JVAM+4OHE1pr2RslKBCwDpTSP
	NfD7sY83RalykZrvWyFfH6gzkXGjIfMQhvY4IUtudZioI0fDZeMxDayCMACVnYk8jzT2rZNEJbQ
	cVlHoSw+EQLxxEVKtI00RryDeYYHKwY=
X-Received: by 2002:a17:902:d4cc:b0:2ed:1cb7:79a2 with SMTP id d9443c01a7336-2f58079e5c7mr3451095ad.25.1797612529606;
        Fri, 18 Dec 2026 08:48:49 -0800 (PST)
X-Received: by 2002:a17:902:d4cc:b0:2ed:1cb7:79a2 with SMTP id
 d9443c01a7336-2f58079e5c7mr3450895ad.25.1797612529039; Fri, 18 Dec 2026
 08:48:49 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216042525.65520-1-seanjc@google.com> <20261216042525.65520-5-seanjc@google.com>
In-Reply-To: <20261216042525.65520-5-seanjc@google.com>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Fri, 18 Dec 2026 17:48:37 +0100
X-Gm-Features: Aa3M54qelVlAs82TajuEb34ZdCznHDBzax0XFvi3uAHJe9UP5N_JOzxSQbzoy2k
Message-ID: <CABgObfbz9kFroycxUPm1dikheJKOQnwgOr8zFqdkbw-3FT=39g@mail.gmail.com>
Subject: Re: [GIT PULL] KVM: Selftests changes for 7.5
To: Sean Christopherson <seanjc@google.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:25=E2=80=AFAM Sean Christopherson <seanjc@google.=
com> wrote:
>
> Support for TDX VMs in selftests is finally here!
>
> This has a minor (but confusing at first glance, at least for me, probabl=
y
> because I'm terrible at reading Make syntax) conflict with kvm/next due t=
o the
> s/GEN_HDRS/GEN_SYSREG_DEFS change from b2ddd6af0646 ("KVM: selftests: Fix
> arm64 sysreg header dependencies").
>
> The relevant snippet is:
>
> @@@ -398,12 -413,16 +423,16 @@@ $(LIBKVM_STRING_OBJ): $(OUTPUT)/%.o: %.
>         $(CC) $(CFLAGS) $(CPPFLAGS) $(TARGET_ARCH) -c -ffreestanding $< -=
o $@
>
>   $(shell mkdir -p $(sort $(dir $(TEST_GEN_PROGS))))
>  -$(SPLIT_TEST_GEN_OBJ): $(GEN_HDRS)
>  +$(SPLIT_TEST_GEN_OBJ): $(GEN_SYSREG_DEFS)
> + $(LIBKVM_OBJS): $(KVM_GEN_HDRS)
>   $(TEST_GEN_PROGS): $(LIBKVM_OBJS)
>   $(TEST_GEN_PROGS_EXTENDED): $(LIBKVM_OBJS)
>  -$(TEST_GEN_OBJ): $(GEN_HDRS)
>  +$(TEST_GEN_OBJ): $(GEN_SYSREG_DEFS)
>
> The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63=
fb:
>
>   Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)
>
> are available in the Git repository at:
>
>   https://github.com/kvm-x86/linux.git tags/kvm-x86-selftests-7.5
>
> for you to fetch changes up to b4ba473adbc39fc3613527e834464dcc5bfb9f23:
>
>   KVM: selftests: Use __vmread() for the optional HOST_IA32_PERF_GLOBAL_C=
TRL field (2026-12-04 12:39:14 -0800)

Pulled, thanks.

Paolo

> ----------------------------------------------------------------
> KVM selftests changes for 7.5
>
>  - Override mmemove() to prevent the compiler from generating a reference=
 to
>    the built-in memcpy() when linking against musl.
>
>  - Add support for TDX VMs in KVM selftests.
>
>  - Fix a goof in xen_shinfo_test where it would set GFN 0 as the shared_i=
nfo
>    page, and cause the test to hang if the "right" bits where set in the =
page.
>
>  - Fix selftests that interact with NUMA APIs to not assume node0 and nod=
e1
>    exist if there are multiple NUMA nodes.
>
>  - Fix a handful of minor bugs.
>
> ----------------------------------------------------------------
> Ackerley Tng (1):
>       KVM: selftests: Add helpers to init TDX memory and finalize VM
>
> David Woodhouse (2):
>       KVM: selftests: Make the x86 SSE register helpers volatile
>       KVM: selftests: Actually deactivate the HVA-based shared_info cache=
 in xen_shinfo_test
>
> Erdem Aktas (2):
>       KVM: selftests: Add TDX boot code
>       KVM: selftests: Add a helper to issue TDVMCALLs from the TDX vm
>
> Isaku Yamahata (1):
>       KVM: selftests: Update kvm_init_vm_address_properties() for TDX
>
> Javid Rzayev (1):
>       KVM: selftests: Use __vmread() for the optional HOST_IA32_PERF_GLOB=
AL_CTRL field
>
> Lisa Wang (1):
>       KVM: selftests: Require guest_memfd for TDX VMs
>
> Priyanka Mani (1):
>       KVM: selftests: Fix ndata size check in test_mmio_during_vectoring
>
> Sagi Shahar (12):
>       KVM: selftests: Initialize the TDX VM
>       KVM: selftests: Expose segment definitions to assembly files
>       tools: include: Add kbuild.h for assembly structure offsets
>       KVM: selftests: Introduce structures for TDX guest boot parameters
>       KVM: selftests: Expose functions to get default sregs values
>       KVM: selftests: Set up TDX boot code region
>       KVM: selftests: Set up TDX boot parameters region
>       KVM: selftests: Call KVM_TDX_INIT_VCPU when creating a new TDX vcpu
>       KVM: selftests: Load per-vCPU guest stack in TDX boot parameters
>       KVM: selftests: Set entry point for TDX guest code
>       KVM: selftests: Load private memory and finalize TDX VM in kvm_arch=
_vm_finalize_vcpus()
>       KVM: selftests: Add TDX lifecycle test
>
> Sean Christopherson (4):
>       KVM: selftests: Undef musl's PAGE_SIZE on x86 to avoid type differe=
nces
>       KVM: selftests: Override memmove() to prevent "magic" references to=
 memcpy()
>       KVM: selftests: Add macros to simplify creating VM shapes for non-d=
efault types
>       KVM: selftests: Add support for TDX ucalls, via TDVMCALL_REPORT_FAT=
AL_ERROR
>
> Shivank Garg (4):
>       KVM: selftests: Prepare guest_memfd_test for arbitrary NUMA nodes
>       KVM: selftests: Use an allowed memory node in test_mbind()
>       KVM: selftests: Use allowed memory nodes in test_numa_allocation()
>       KVM: selftests: Drop unused sysfs NUMA helpers
>
>  tools/include/linux/kbuild.h                       |  11 +
>  tools/testing/selftests/kvm/.gitignore             |   3 +-
>  tools/testing/selftests/kvm/Makefile.kvm           |  35 ++-
>  tools/testing/selftests/kvm/guest_memfd_test.c     |  53 ++--
>  tools/testing/selftests/kvm/include/kvm_util.h     |  27 +-
>  tools/testing/selftests/kvm/include/numaif.h       |  52 ----
>  .../testing/selftests/kvm/include/x86/processor.h  |  82 ++++--
>  .../selftests/kvm/include/x86/processor_asm.h      |  12 +
>  tools/testing/selftests/kvm/include/x86/sev.h      |   2 -
>  .../selftests/kvm/include/x86/tdx/td_boot.h        |  79 ++++++
>  tools/testing/selftests/kvm/include/x86/tdx/tdx.h  |  16 ++
>  .../selftests/kvm/include/x86/tdx/tdx_util.h       |  85 ++++++
>  tools/testing/selftests/kvm/include/x86/ucall.h    |   6 +-
>  tools/testing/selftests/kvm/lib/kvm_util.c         |   2 +-
>  tools/testing/selftests/kvm/lib/string_override.c  |  14 +
>  tools/testing/selftests/kvm/lib/x86/processor.c    | 105 +++++---
>  tools/testing/selftests/kvm/lib/x86/sev.c          |  16 --
>  tools/testing/selftests/kvm/lib/x86/tdx/td_boot.S  |  71 +++++
>  .../selftests/kvm/lib/x86/tdx/td_boot_offsets.c    |  21 ++
>  tools/testing/selftests/kvm/lib/x86/tdx/tdx.S      |  39 +++
>  tools/testing/selftests/kvm/lib/x86/tdx/tdx_util.c | 298 +++++++++++++++=
++++++
>  tools/testing/selftests/kvm/lib/x86/ucall.c        |  53 +++-
>  tools/testing/selftests/kvm/lib/x86/vmx.c          |   6 +-
>  .../testing/selftests/kvm/set_memory_region_test.c |   2 +-
>  tools/testing/selftests/kvm/x86/sev_dbg_test.c     |  13 +-
>  tools/testing/selftests/kvm/x86/sev_smoke_test.c   |  40 +--
>  tools/testing/selftests/kvm/x86/tdx_vm_test.c      |  33 +++
>  tools/testing/selftests/kvm/x86/xen_shinfo_test.c  |   2 +-
>  28 files changed, 981 insertions(+), 197 deletions(-)
>  create mode 100644 tools/include/linux/kbuild.h
>  create mode 100644 tools/testing/selftests/kvm/include/x86/processor_asm=
.h
>  create mode 100644 tools/testing/selftests/kvm/include/x86/tdx/td_boot.h
>  create mode 100644 tools/testing/selftests/kvm/include/x86/tdx/tdx.h
>  create mode 100644 tools/testing/selftests/kvm/include/x86/tdx/tdx_util.=
h
>  create mode 100644 tools/testing/selftests/kvm/lib/x86/tdx/td_boot.S
>  create mode 100644 tools/testing/selftests/kvm/lib/x86/tdx/td_boot_offse=
ts.c
>  create mode 100644 tools/testing/selftests/kvm/lib/x86/tdx/tdx.S
>  create mode 100644 tools/testing/selftests/kvm/lib/x86/tdx/tdx_util.c
>  create mode 100644 tools/testing/selftests/kvm/x86/tdx_vm_test.c
>
