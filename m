Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730730;
	b=VN7/+kJ68MEm035p/zgEPXMWok7gQfl2LGF614uQxmkaaQua+1NyUgDhzedJ8DDBXozB
	 tmMlefWA+Rocc2sONcaVqmSI1pynDxa+0HAcCsNrK4mAV6GJkzz+aBh7tvJaUh56lMBqs
	 DQAzrrWnfYCWicm8czf6JM46ZnhemNCeFtZ+6neDBjTcAKkOeZaz5Gqp21ET+9NPIaLne
	 aAOMcSJdYV2AQft2kLVuZKWOsp7LK452NcS+r9sy+OvRV5IUc98l0HViM6Q9noG8KyPDX
	 QX8vJapqbPRnL5vq6ch+i5dtqEYfIWc8OZJ1GS5FZmLfkQJ+A6mCv8vUXiGziSK6w0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:Date:Message-ID:References;
	bh=nlQnQuztAzVfvGX5p1+lGl72+SFI7++aaSZPM/IRdX4=;
	b=IK+5D8u7sgiiw58kRtOVWUMLcEKdi3xB9zbouVS9sPOnRz4QPZs93S11FY3VgUVoLok3
	 XLUls6HN6ZDa4O4vyuX7XCCj7fXWPOncE0APS/BNU6GV+kaMpB0jTnt6LAErVwbc/YpWm
	 ldKQejFOoMMJkQ+4AA9gtMhqau/cu8M5F9vSWgbtQCPHKIEQZ8C1F/jQ3O16lue4A+CJ1
	 pIpVc0pzygv9mhwBCKtXE7DWo/gK3BP7dEmaTENlqRa74xTUYr2MnumwI8D+Njy5NxB1P
	 i3Twnwo8BgTSvNA5DmFu/+8wP7EP3QUbp5eOdN+8LCNaU6/DDuj5Y9zaV9a3SEfo6BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="z9U/lYzg";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70930606A32D
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 11:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70930606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z9U/lYzg
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so5277677c88.0
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 03:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796730728; x=1797335528; darn=vger.kernel.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nlQnQuztAzVfvGX5p1+lGl72+SFI7++aaSZPM/IRdX4=;
        b=z9U/lYzgk693Zj7Q6b4SSOJh0i9R8ZCrdKycd1ktNxN+NCiu3wxUhwpPyV5fMh1Nuh
         YBfFN+zfpSM5OUVppqJU/MP+x9/prQGMxMOOoV5Hk7zga2N4Gr48BBbBaZIAC0PGlGad
         wuiCD3wzZtPrcniZAzRnRoz3kM2iZUiBo0QBp+vEL/KW+ryzoWf4wwWqDqrnSa7eetjE
         f1cLAJySYDLD/ykM5lR3P3iQ2NPA3CMQIeN04JsZWMtSMYi8p4zaLTnOc6ZT1wacOb6V
         HLGATZU/0rfGNdg6PS2Y4ya14zRE4BR6kuQgss8XEJqDOOXFT3/v4JaLWKO8g4ShAHhy
         K2Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730728; x=1797335528;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nlQnQuztAzVfvGX5p1+lGl72+SFI7++aaSZPM/IRdX4=;
        b=Fhspz3BemWnDoRMPffpTldV6aMDfLm8r0gpUbaSf2gNxnyM4orK6swQDlisunOF0Ln
         3PHUTcAeiDtJ6/cVtzC5zb8y9wUoaIbAAh7lFBUEsuRAY9bBDH3uuYMNk10+yKPfj8Bz
         uwc442qCEO51lzJdc6R1WyviiWgi9QIhLavr1r/0Ksgb0WoZyArXTqguWDPwm+MmZuGm
         ZRa9hOsOfWBhVl/gqzbWieNjL5oMZbAow0cJ2pWUyGx1j9QgcJjfawSrx1jsx/hoAl8I
         l1OEPiZ5BvPyRRhmbmLvIX8vJcOlnsHMld2HwJlCIii6Vxphue9EZg8/aj078gsBPe0z
         bRUQ==
X-Forwarded-Encrypted: i=1; AL+hErFgCL2QcjjyGb5cagk6biwhyGCH/mgk6zhbzJy9JaQeoqORHJD7trS+PteKlZJrP/HDSuo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/faJ7enKyIIQchrrqEWSt4L5XvRNetsXGlxPd3eXZQH6juFSFZ
	FSm9qRgcmWIL3ooVnGP+3sRVJDm1kpa10/2fYQRUgY/FH0QoalosG7twtSXnTA==
X-Gm-Gg: AZFdTZf0bCQkbWM4rnzOWWkSMRiN+dw08FzDtks9z3EsXAXQKPhIPIqLlJHk2TCq88w
	dIdlHlsrcX8lmB8tRsvrBNXx5NyjQ4uYvnKgy4zFwfxdc5AEC4shDtgc1DuqEFLsr5w0XY3zrO8
	0lqWadU9cyz4D3swUiShb1yfsoMiWmm8hQvVHQQ1Xd8VrajNNJRUIRhpH6Lq7FMOmBqD6Swwibe
	pDe4qkxTyzQMQoEhfwIza+LJMRpZYxaJzfd9NyOFSMmXXD6gDx6tlMmRYhG6Fe8iF/ubOCeU7g2
	TRBW/P0kc7TFQVN12//yJ+AbJ9whPAbcLdD4eXn6sLmTC2X6Gk8EYj0VAr30d2IUPt8BKjku/PZ
	5tHy8RHUE8q/gCXzd8dSQva5527T1BmtCoQQL9+tVxfv4WqioCEGscPn5zsv0BSYb04DjQDzrDa
	uHXwwHSV0qIiGyS/zRSHectC7nMmZBpiXiwMI0ZuEHLbP38UiS9Z4MeRPOIMb0D/RaBdgDzc99X
	KJLF8uYpoERCeozKxVKTRMlkaUVLaVjdNXfVwSRPMl7dSdmYBokjrzNJHaSQTkA8X7nj+STB+p4
	ji29/A9rehXXfD8PXnvR6101xvM=
X-Received: by 2002:a05:7022:ea55:10b0:192:74cf:1db2 with SMTP id a92af1059eb24-1b5ed0cb45emr5530205c88.11.1796730728236;
        Tue, 08 Dec 2026 03:52:08 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d643dbd2sm44779157c88.6.2026.12.08.03.52.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:52:07 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org, Madhavan Srinivasan <maddy@linux.ibm.com>, Venkat Rao Bagalkote <venkat88@linux.ibm.com>, linux-kernel@vger.kernel.org, chleroy@kernel.org, Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, kvm@vger.kernel.org
Subject: Re: [PATCH 2/2] KVM: PPC: BOOK3S HV: Use ksm_disable() for secure guests
In-Reply-To: <aw7bdETexi6sYIdb@gremlin>
Date: Tue, 08 Dec 2026 12:17:12 +0530
Message-ID: <ld60uv4f.ritesh.list@gmail.com>
References: <7510ddb55a34e8a669eb7c2624d652264701bfba.1794537345.git.ritesh.list@gmail.com> <0500fbfbb98776091c89584155368610095b4dd5.1794537345.git.ritesh.list@gmail.com> <aw7bdETexi6sYIdb@gremlin>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list


Hi Lorenzo,

"Lorenzo Stoakes (ARM)" <ljs@kernel.org> writes:

> On Fri, Nov 13, 2026 at 08:21:14AM +0530, Ritesh Harjani (IBM) wrote:
>> Pages of a secure guest are moved to device private memory with
>> migrate_vma_*(), which can't be done for a KSM page. So, when a guest
>> wants to switch to secure mode, kvmppc_memslot_page_merge(), walks the
>> VMAs backing each memslot and calls for ksm_madvise(MADV_UNMERGEABLE) on
>> them. It does the reverse if the H_SVM_INIT_START fails or when the
>> memslot is getting deleted.
>>
>> Instead of using ksm_madvise(), one can use ksm_disable() on the mm.
>> IIUC, ksm_disable() was introduced for this purpose itself in commit
>>   2c281f54f556e ("mm/ksm: move disabling KSM from s390/gmap code to KSM code").
>>
>> Also, it seems there are other existing issues in current code.
>> For e.g. The current code can turn KSM on for the memory the VMM never
>> marked mergeable. This can happen say for a guest whose H_SVM_INIT_START
>> fails and therefore the cleanup routine ends up setting VM_MERGEABLE on
>> it's memory.
>>
>> Note: This was spotted and reported in one of the series which was
>> converting legacy vm_flags_t to vma_flags_t, showing concern around why
>> powerpc has to call into an mm internal functions. Besides, this is the
>> only remaining user of ksm_madvise(), outside of mm.
>>
>> Let's fix the existing issues and also address the reported concern.
>>
>> Reported-by: David Hildenbrand (Arm) <david@kernel.org>
>> Closes: https://lore.kernel.org/linuxppc-dev/1c0b1368-a381-4b25-bba9-7a4f8e92b764@kernel.org/
>> Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
>
> Thanks, PPC guys should take a look

I also work on Linux on PowerPC (other than filesystems/ext4 area) :)
But yes, will get an Ack from Maddy on this.

I was thinking that these two patches should go via PPC tree, however, I
guess your patch vm_flags_t -> vma_flags_t conversion is not merged in
upstream yet, which can cause a merge conflict with this patch.

I can wait till -rc1 release and then rebase this to be queued in
for -rc2.


> but I love us un-exporting ksm_madvise() lovely :) So:
>
> Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org> # mm bit
>

Thanks for the review!

Sorry about the delay in responding - was on travel last week due to
other work priorities. Cleaning up the backlog of patch reviews this
week.

-ritesh


>> ---
>>  arch/powerpc/include/asm/kvm_book3s_uvmem.h |  1 +
>>  arch/powerpc/kvm/book3s_hv_builtin.c        | 26 ++++++++
>>  arch/powerpc/kvm/book3s_hv_uvmem.c          | 69 ++++-----------------
>>  mm/ksm.c                                    |  1 -
>>  4 files changed, 40 insertions(+), 57 deletions(-)
>>
