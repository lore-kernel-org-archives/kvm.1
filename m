Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816812;
	b=0qTVzCMvGsYVoBQnm30+NZh3XZdTYBvsXkIoXkTFdLhL8/AxcH845dh5PTeEHnHWT80M
	 w5BqSGJ9k3kVtF6sZkChpN8gjcKBibn+CcTu1ofm1JA4U5R1vlLU9GVBSQ8kXmF2jGSFR
	 mStsSSSAiXNpJxAaFtQUqzLgBqVMaYstgjrpfQpn76MuYQtPPfv2f96K3tx+nV5rMaQvV
	 JEuneGFQyT7rjQlNBAlYWoB7Vgnq9KR3uE8n4va+w2IWtRdKJBgsq878tGE+SA8HiIUVB
	 g2zgFmkVH0P1bocqYDtlMj9GLRRfUAWyrGofH+ONscrILeGkcxvHxQuGCj0nBlRFPmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816812;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:Subject:To:CC:
	 References:From:Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=223j7q9VEosiun+XbmcmxPIev+45NAUj2KCTqxYmJcM=;
	b=teue2+mxS97BBzxtgCD9yQ3wMKBliAmfN3XnlZdq3Mi4cjErncusg1rDs8Uc6xnXhLXI
	 mCwEx0m7sqhAvKtEOqhS6R3lPkLmTF8kUp2UBEr5iHpoX6k14a5MPutzbqpdQJ6F8CQCR
	 K9duvMqh5kGPP33KxFX50/2opjR9IYBcqDHQD524PAFiNpSnFoKaJi9sHx0TaSO7V+SLX
	 C1cdTxw8uPkMl40nKiB8wI5nOw3GiWzXMZwi96D3HsM8Gek7bQJ9vCsV6JmH1HWFmWil3
	 PXPAnGkZYy9ErNnGJXe5h1ecvbQXH/FVNSmkLktdhPPZunWm6p2lXXvTxfTITNL3XQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=S+sp+ldX;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D511F606A31A
	for <kvm@vger.kernel.org>; Mon, 21 Dec 2026 01:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D511F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=S+sp+ldX
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=223j7q9VEosiun+XbmcmxPIev+45NAUj2KCTqxYmJcM=;
	b=S+sp+ldXZPwSN6WYZ/I0HPZ9YE98mAt7a1z35BAydUPFh53YVoTsnXwAKHdhCCyeQxJ4vFtOH
	r2gRl9hHey7Ro2cZjQTpPODOceMkxm14iT1TWjqBfpxqOGaH/oMmZBb8EE45eDb1x/90qQxRuDy
	1e967WDOR4jNDs9m1Dw02aI=
Received: from mail.maildlp.com (unknown [172.19.163.214])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jt1236jVdzLm2h;
	Mon, 21 Dec 2026 09:31:39 +0800 (CST)
Received: from whupemk100014.china.huawei.com (unknown [7.152.184.20])
	by mail.maildlp.com (Postfix) with ESMTPS id AA9234057C;
	Mon, 21 Dec 2026 09:33:21 +0800 (CST)
Received: from [10.67.121.110] (10.67.121.110) by
 whupemk100014.china.huawei.com (7.152.184.20) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 21 Dec 2026 09:33:20 +0800
Subject: Re: [PATCH v2 2/2] hisi_acc_vfio_pci: report the size of BAR2 through
 get_bar_len()
To: Alex Williamson <alex@shazbot.org>
CC: "kvm@vger.kernel.org" <kvm@vger.kernel.org>, "Simon Song (SW-GPU)"
	<xinmengs@nvidia.com>
References: <20261211165300.3649359-1-xinmengs@nvidia.com>
 <20261211165300.3649359-3-xinmengs@nvidia.com>
 <20261214112338.7ffdf6e3@shazbot.org>
 <99337632-9406-8ebd-bfd6-0a60198cc5b9@huawei.com>
 <20261217215947.29c3dc31@shazbot.org>
 <c7089628-729e-48ae-76b4-f9de06e92812@huawei.com>
 <2cb45aef-17a9-2239-2ed5-11f585f1ac00@huawei.com>
 <20261218095754.782e36f2@shazbot.org>
From: liulongfang <liulongfang@huawei.com>
Message-ID: <74c9ecf3-1d71-0aef-9fdf-6a3f9e1f6484@huawei.com>
Date: Mon, 21 Dec 2026 09:33:20 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:60.0) Gecko/20100101
 Thunderbird/60.8.0
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261218095754.782e36f2@shazbot.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 whupemk100014.china.huawei.com (7.152.184.20)

On 2026/12/19 0:57, Alex Williamson wrote:
> [joining back the list]
> 
> On Fri, 18 Dec 2026 14:57:45 +0800
> liulongfang <liulongfang@huawei.com> wrote:
> 
>> On 2026/12/18 14:34, liulongfang wrote:
>>> On 2026/12/18 12:59, Alex Williamson wrote:  
>>>> On Fri, 18 Dec 2026 11:56:14 +0800
>>>> liulongfang <liulongfang@huawei.com> wrote:
>>>>  
>>>>> On 2026/12/15 2:23, Alex Williamson wrote:  
>>>>>>
>>>>>> Hi Longfang,
>>>>>>
>>>>>> This series looks good to me and offers a significant cleanup, removing
>>>>>> all the custom handling of read/write/mmap, and closing gaps in config
>>>>>> space BAR sizing and ioeventfd.  I intend to merge the vfio-pci-core
>>>>>> support for v7.5 and I'll bring this along unless you object or insist
>>>>>> on a precursor that drops ioeventfd ioctls as a stable fix.  Thanks,
>>>>>>     
>>>>> Sorry for the late reply. This approach has a problem. When I fixed that issue earlier,
>>>>> I did consider this fallback to the emulated access method.
>>>>> However, this emulation method has a limitation: it only supports
>>>>> 8-byte read/write operations. For some complex devices (such as our
>>>>> hisilicon device), a direct 16-byte read/write is required, and
>>>>> 8-byte read/write causes problems — it directly leads to a
>>>>> driver-load crash: "synchronous external abort in
>>>>> hisi_qm_wait_mb_ready, ESR = 0x96000010, faulting instruction ldp
>>>>> (0xa9400460)."
>>>>>
>>>>> Therefore, this solution is incomplete.  
>>>>
>>>> Hi Longfang,
>>>>
>>>> I'm a little lost.  My read of the changes here is that the exposed BAR
>>>> size is the same as the current mainline code, including the PAGE_SIZE
>>>> constraint for reducing the BAR size for migration.  The BAR should
>>>> therefore have the same access through mmap.
>>>>
>>>> The read/write access has always used the vfio-pci-core handlers, only
>>>> bound by the reduced BAR size, now in the core rather than the variant
>>>> driver.  None of these have ever supported 16-byte access.
>>>>
>>>> The ioeventfd also only supports up to 8-byte writes, but this series
>>>> is only limiting it to the exposed half of the BAR.  It's not a new
>>>> access mechanism.
>>>>
>>>> The only other effect is that this change enables the emulated BAR
>>>> sizing in config space, but it's governed by the same resulting BAR
>>>> size, which appears to be identical to mainline.
>>>>
>>>> Which if these is your concern, and can you identify exactly how the
>>>> device is exposed differently?  Thanks,
>>>>  
>>>
>>> Hi Alex:
>>>
>>> This issue is not a concern, but a problem actually found in testing. In the modification
>>> approach of that earlier patch (Fixes: 6abdce51af1a ("hisi_acc_vfio_pci: Restrict access to VF dev BAR2 migration region")),
>>> I did try using the read/write approach, and it crashed directly:
>>>
>>> `qm_mb_read` in `qm.c` uses the ARM64 `ldp` instruction to read 16 bytes, and `qm_mb_write` uses
>>> `stp` to write 16 bytes ("mailbox is 128 bits and requires a single read/write operation").
>>> KVM MMIO emulation can only handle single-register load/store (≤ 8 bytes): `arch/arm64/kvm/mmio.c`:
>>> `data_buf[8]`; for `ldp`/`stp` (16-byte paired register), ESR ISV = 0 (no valid syndrome),
>>> so KVM cannot decode it and takes the NISV path, injecting an SEA or `KVM_EXIT_ARM_NISV`.
>>> QEMU's `kvm_arm_handle_dabt_nisv` only injects `ext_dabt_pending` without emulating
>>> → the guest receives a synchronous external abort
>>> → the driver crashes.
>>>
>>> As this result shows, read/write access has only ever allowed 8-byte write operations,
>>> and this limitation actually causes problems on devices that require 16-byte writes.
>>> Therefore, the problem is not with moving the BAR size restriction from the device driver to
>>> the vfio core framework; rather, automatically degrading to read/write access for
>>> unsupported BAR sizes is incomplete — it needs to take into account that these
>>> devices have a requirement for 16-byte read/write access.
>>>
>>> Thanks.
>>> Longfang!
>>>  
>>
>> Hi Alex:
>>
>> This patchset of modifications carries an issue that can cause a kernel panic.
>>
>> Root Cause
>> ==========
>> HiSilicon QM mailbox hardware strictly requires single 128-bit (16-byte)
>> atomic bus transactions. However, KVM MMIO emulation and vfio-pci-core rw
>> paths only support up to 8-byte accesses.
>>
>> When get_bar_len() returns 32KB on a 64KB-page host, vfio-pci-core silently
>> drops VFIO_REGION_INFO_FLAG_MMAP instead of failing. QEMU then falls back to
>> trapped MMIO emulation, which breaks 16-byte mailbox accesses and crashes
>> the guest.
>>
>> Old vs. New Behavior
>> ====================
>> - Original driver: Hardcoded VFIO_REGION_INFO_FLAG_MMAP. On a 64KB-page host
>>   with 32KB halved BAR2, QEMU's mmap() failed immediately with -EINVAL,
>>   preventing the VM from booting with a broken device.
>> - New patch: vfio-pci-core sees 32KB < PAGE_SIZE and strips the MMAP flag.
>>   QEMU skips mmap() and boots the VM with MMIO emulation, leading to a
>>   runtime crash when the guest touches BAR2.
>>
>> Crash Flow (Reproduced on 64KB-page ARM64 Host)
>> ===============================================
>> 1. vfio-pci-core omits VFIO_REGION_INFO_FLAG_MMAP (32KB < 64KB PAGE_SIZE).
>> 2. QEMU registers BAR2 as trapped MMIO instead of mapping it in Stage-2.
>> 3. Guest loads hisi_sec2; hisi_qm_wait_mb_ready() -> qm_mb_read() executes
>>    a 16-byte paired-register load instruction: ldp (0xa9400460).
>> 4. Stage-2 fault traps to KVM with ESR_EL2 = 0x96000010 (ISV=0). KVM cannot
>>    decode 16-byte ldp/stp instructions and exits via KVM_EXIT_ARM_NISV.
>> 5. QEMU's kvm_arm_handle_dabt_nisv() injects a Synchronous External Abort
>>    (ext_dabt_pending), causing an immediate guest kernel panic.
> 
> IIUC, there's a scenario where the current mainline driver exposes the
> MMAP flag in REGION_INFO, despite the fact that mmap will
> deterministically fail due to PAGE_SIZE, while at the same time, the
> device requires mmap support to perform 16-byte load/store operations.
> Further, you rely on a specific error behavior in your VMM such that
> the VMM commits to the mmap access path based on the REGION_INFO flag
> and will fail the entire VMM if that mmap is not successful.
> 
> Did I get it right?
> 
> If so, this is incredibly broken behavior.
> 
> This series is CORRECTLY reporting the MMAP flag for the device,
> resolving the VMM exit scenario.  If I'm getting this right, the
> solution is in the driver here.  It should never expose a device to the
> user for a scenario where mmap is required but not supported; the probe
> function should fail.
> 
> This looks like something that needs to be fixed in the driver.  Please
> send a patch to apply during the rc-cycle.  Thanks,
>

Yes, the understanding of the overall functionality is accurate.
The current solution is that, after adding this patch set to `vfio_pci_core`,
we need to add a check in the `hisi_acc_vfio_pci` driver: for this kind of scenario
where mmap would fail abnormally, intercept and bail out directly in `probe`,
so as to prevent exposing the broken device to the user.


I'll prepare this patch as soon as possible and send it to you after verification
and testing.

Thanks.
Longfang!

> Alex
> .
> 
