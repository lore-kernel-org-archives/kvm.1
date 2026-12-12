Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037240;
	b=HQyT0kgRVSZ3LkkzQl7sgZ52TvjhInpbuHbJNoWDcP5ZC39FMuupOGYIh4vH3RSsW7F/
	 BTgEJPkXwiu20GnAHhX4WOGycDNYbei3BYjeFYSmwkEMwlBV5fkW6+a5pEqq0bWlSb2PO
	 d0Eg3OsYN8zl/M62BqZP4d7HAvVle1J8+F1gQkvIPFd77Om66twj5lenac5swwJPiIe2a
	 ErwDm9QK+qFRgVk5PPfSpruvIDpAITeZlq3XzQEecQneXSZNikUFiU0fp5lnnL/77mRAR
	 LXR3c9oybSlnMSNRhz5qQB1ck4656YN1zT2CeKgkG+8UdAV/doE34kOqiDxDB8g5Y0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=/sJ4Ry7yXi1S0VcZK9X+JIFN93Bcu8Nm6uPakdP3Svg=;
	b=xWsCqtS4OwYZoYKnIwW2I7Qti5excFKpFfNK8HXWjuPuBhwMeTohOBURovu9ZbWvVvIT
	 F8xyZedqGyRvXB2/lmoTsx+IGUQ54DyNuQqKxG9NwLqE9cFqOnJcVP9u8vtMEjpp625wm
	 fy9rAIeaXpiYThZrlvjaQyDjPvUHfGEbgXZJW0rDiPRsY2bQ09046iv2ZeOFwI85SO4mu
	 WN6+xTskiDaOMt9kKiFaC36aeQCCCPVnHBXqaehcL+s+ZXBxhbVW2VBCyfzfJMEOKbqYT
	 WX4NBMkga8doZ17mLHiSzxCIzgItZUtsOl9IWt2wgAqxqkROq2S6K8faUs9qCZWsVsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CmDmzb2Y;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAFC8606A31A
	for <kvm@vger.kernel.org>; Sat, 12 Dec 2026 01:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAFC8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CmDmzb2Y
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f146d5607aso33205ad.0
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 17:00:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797037239; x=1797642039; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/sJ4Ry7yXi1S0VcZK9X+JIFN93Bcu8Nm6uPakdP3Svg=;
        b=CmDmzb2YtHAHppq2Bxl129jF6jnjsSUCTF2BH5mPUM8tCtUkIghvwJYeiQ4B/VdTkx
         QXqHCPGkxWnWeIjLh0A8TPkwDyDb/1ayFrBv0/sTumlmpxxibc9Hjwv3V+zKGfxlVTtZ
         eQ1ZAcrUnL7pChO+Qeq7icUCgA4DiGVMW4MrVb3TlWapcrhGzXiChmhkVYwQjzuiY6P5
         qGxSdy6yF3gABthNAhS5Zp8yG48qp6RWCbYdTw8GE3B/A71gQ52DjJyRKp5hRchMqGSZ
         HTxMolF9JmW2QwSuW41vAiC8T0DqASi5xitIEKmvmr8ImPNAYeLZu0LuWoqiEBmTskXT
         1RfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037239; x=1797642039;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/sJ4Ry7yXi1S0VcZK9X+JIFN93Bcu8Nm6uPakdP3Svg=;
        b=FT23j8LYVBOLFFJEOaRYisqaFBug39TEqDBQJXriyd/WEK55MaQfs0XBQw4SwsPga4
         sZ2+8nPdo/5T2N4qs7fkSoYzvUiuZyFq91IxliPzUiO4Oqul/13N7NwUdovh1Uqw0RPl
         bH/Bo0ptaKWmmX6XXV/Ol2h7qsKzkpJ9GFc4t/47X3nk2jz4WsOz8UVW27f7YFcIRdTJ
         EJrYth0K7gISYHVu1qf9rUS7LX7dbq30waHrEhblf3eHfVNFnlPxGbb7vp5WVhKD5QQh
         YNdoDsg2QFPCPoH3p27l6CiGnz902Jo6nlTgMydb8y0KhokN3js61bTyzyA8xKrMLbSp
         lsyg==
X-Forwarded-Encrypted: i=1; AL+hErG5CSxv0ElZuugcefI87+El+na9YfFLVnJEE838+Y9oIuUPHToclUeSngesjzTh5v84kB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJ5WxODlUYXHPAPsIJiPJJyGmlvHckR+QUywQTA/nNlh6z1YBI
	shSRNIFpe5JkHIthgZKjoqzr2m8SjSzl0fBbTG5Giq2zTylNqd0xpAsRYSXTqnM0gw==
X-Gm-Gg: AZFdTZfZfKb8XCZKZ1H1nCkHbD6ILRwgHjC35GVZGob1orHMD6VTqpfVkwGaV/MN+Zg
	ioXneUDDnplgXhAiqPt7O9Nv2QFE0s6mgnSbx+qMPiMkuuJE9JYkC2iaKgZrnAbsv5cgBKnp3Lz
	rRySGGXFkRxWhstrHdxc/Qn8Ko+OiqbyfhtPLnw/4+alWBQmhtwRrV1O7tef1kDTEsi5kNcQKyn
	OgccFxZ8KJKc03t90bdRrmDV81eAt28sQOll8X0sIaoou3WyKDvuOcDiIvu7tI4JN+AZ/g36Dmj
	f63oeT2lGtgF+eaFr9TlXILhlCfulYHNDfireJkL3gBPRuOFnuz22LvirmZ+YcYE56F5JG4F3OR
	//7qoO37Sy7He/agNAGe837fiMPopOGzCTtW8QvpgmWOGkht9LVbfkcO4jVJzU7IZbbc/X7M6ZZ
	+lnbB1yQ50D3OXsY/E3G2HrweqHIGLOOuPIWcJRQIiYzG6B+8jXy1gdVRvo9XJscfhX2uT6TPuU
	mVmcdgG1BgMKIoBj8jizHgGIROtTjI/ms2ftNUxUWyYu/OwvJAqfnJmSHEi3eFzOGjjq+SpmKJB
	9NpBc2fJTTepNHN0z2bEfFJmPa8Z0cHxZSOLiLtf13ijZFx8ZZwc4lGGp7aC040Lx8Ytvey/h/o
	c/1TY18aPRg3ijnta9lIDgYAZQOro5Kg=
X-Received: by 2002:a17:902:e5c5:b0:2dd:8958:f8d5 with SMTP id d9443c01a7336-2f499021108mr1340385ad.6.1797037238405;
        Fri, 11 Dec 2026 17:00:38 -0800 (PST)
Received: from google.com (60.89.247.35.bc.googleusercontent.com. [35.247.89.60])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e96a9dc638sm314087b3a.26.2026.12.11.17.00.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:00:37 -0800 (PST)
Date: Fri, 11 Dec 2026 17:00:34 -0800
From: Vipin Sharma <vipinsh@google.com>
To: Mina Almasry <almasrymina@google.com>
Cc: Alex Williamson <alex@shazbot.org>, Peter Xu <peterx@redhat.com>, 
	Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, David Matlack <dmatlack@google.com>, 
	Shuah Khan <shuah@kernel.org>, James Houghton <jthoughton@google.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Raghavendra Rao Ananta <rananta@google.com>, 
	Simon Song <xinmengs@nvidia.com>, Matt Evans <matt@ozlabs.org>
Subject: Re: [PATCH v4 3/3] vfio: selftests: Test BAR write faults after
 clear_refs
Message-ID: <20261212005622.GB1084876.vipinsh@google.com>
References: <20261211190049.1029532-1-almasrymina@google.com>
 <20261211190049.1029532-4-almasrymina@google.com>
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
In-Reply-To: <20261211190049.1029532-4-almasrymina@google.com>

On Fri, Dec 11, 2026 at 07:00:49PM +0000, Mina Almasry wrote:
> Add a regression test in vfio_pci_device_test to verify that huge_fault
> on writable MAP_SHARED VFIO PCI BAR mappings handles write faults after
> soft-dirty tracking clears VM_SOFTDIRTY and downgrades vma->vm_page_prot
> to read-only via /proc/self/clear_refs ("4").
> 
> Read the runtime PMD hugepage size from sysfs, use
> vfio_pci_find_mem_bar() to locate a verified memory-backed BAR of at
> least PMD size, and inspect the BAR VMA in /proc/self/smaps to confirm
> both huge-fault eligibility (THPeligible: 1) and active soft-dirty
> tracking (VmFlags contains "sd" before clear_refs and is cleared
> afterward) so unsupported configurations skip cleanly instead of
> false-passing.
> 
> Zap existing BAR mappings via PCI_COMMAND_MEMORY before each sub-test to
> verify both:
> 
> 1. Read-then-write fault sequence after clear_refs, exercising in-place
>    huge PMD/PUD write-protection upgrade via wp_huge_pmd()/wp_huge_pud().
> 2. Direct initial write fault on an unpopulated BAR VMA while
>    VM_SOFTDIRTY remains cleared, exercising
>    vmf_insert_pfn_pmd()/vmf_insert_pfn_pud() with FAULT_FLAG_WRITE set.
> 
> Suggested-by: Alex Williamson <alex@shazbot.org>
> Cc: David Matlack <dmatlack@google.com>
> Cc: Matt Evans <matt@ozlabs.org>
> Signed-off-by: Mina Almasry <almasrymina@google.com>
> ---
> v3 -> v4:
> - Verify soft-dirty support directly on the BAR VMA via /proc/self/smaps
>   ("sd" present in VmFlags before clear_refs and cleared afterward)
>   instead of relying on clear_refs write() returning -EINVAL, preventing
>   false passes when CONFIG_MEM_SOFT_DIRTY is disabled, per Alex
>   Williamson.
> - Read runtime hpage_pmd_size from sysfs and verify THPeligible in smaps
>   so the test requires a PMD-sized huge-fault-eligible BAR across page
>   sizes and skips cleanly when THP / huge_fault is unavailable.
> - Write and read back inverted/restored values on both sub-tests to
>   verify the stores complete and leave BAR memory unchanged.
> - Drop David Matlack's Reviewed-by tag given the changes since v3.
> 
> ---
>  .../selftests/vfio/vfio_pci_device_test.c     | 152 ++++++++++++++++++
>  1 file changed, 152 insertions(+)
> 
> diff --git a/tools/testing/selftests/vfio/vfio_pci_device_test.c b/tools/testing/selftests/vfio/vfio_pci_device_test.c
> index 1b1baa1e1c85..54e11e226768 100644
> --- a/tools/testing/selftests/vfio/vfio_pci_device_test.c
> +++ b/tools/testing/selftests/vfio/vfio_pci_device_test.c
> @@ -1,10 +1,15 @@
>  // SPDX-License-Identifier: GPL-2.0-only
> +#include <errno.h>
>  #include <fcntl.h>
> +#include <stdio.h>
>  #include <stdlib.h>
> +#include <string.h>
> +#include <unistd.h>
>  
>  #include <sys/ioctl.h>
>  #include <sys/mman.h>
>  
> +#include <linux/compiler.h>
>  #include <linux/limits.h>
>  #include <linux/pci_regs.h>
>  #include <linux/sizes.h>
> @@ -104,6 +109,153 @@ TEST_F(vfio_pci_device_test, validate_bars)
>  	}
>  }
>  
> +struct vma_smaps_info {
> +	bool thp_eligible;
> +	bool soft_dirty;
> +};
> +
> +static int read_hpage_pmd_size(u64 *size)
> +{
> +	unsigned long long val;
> +	FILE *f;
> +	int ret;
> +
> +	f = fopen("/sys/kernel/mm/transparent_hugepage/hpage_pmd_size", "r");

There is lib/sysfs.c file intended for /sys/* related read. We should
move this function there in generic way.

