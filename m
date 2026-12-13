Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168798;
	b=F6V2LLjgAAs/XJKkpuduQze629Jr8/Et5FLB6nx0vEHXfqcJkNOcEWpWz+tYgcvwMO5+
	 1PkjPOyEjOhQnt8LyOIkxOex/Cd1yxgxejTqfQBHEEbDcQDv5xwadJEQ3PBIaGiLR5Rvm
	 WPmRzrLgo5oOseOYD4yMO/5jDd/S+tRABDo/7NV6h0orn0RNE8qbw0CjHOcVmydsPJGI0
	 k4qvkNMo1L5bNa+XfVz7dUf9OQiTonrCsfAk5TJ788DoBF4fJ2HHak6TvziEFYc9HvDAO
	 GoemykRRYa7nF4niDhU0IgHqtxiLCPwUG5gKJgxsLYz0erCvVX7XkOr7AD1/PB0rYLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168798;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mdUtuFTV89R/E9NFx+/zLBiS3WqAIkAIplUE+DsKgC4=;
	b=URmBBZ7JIGbKpMn1VCVnSsgUUG9grsRXO8lSRahbKWdZsce16Ia2eMuDrup71DU8z51k
	 SkOOUApddz1BQv3MdZ1X2DEN/1ZxS972v7LIzfbfzo6YyQKTyeLfmDf5BaGAjyywntfnG
	 0zFo6XnsYv1Hy2T4xp+TLpmnWxLYXPS5HY0+6GAbPsvF0+A4Zy2f+xWa6tjMBGU9fYXWw
	 qK0XfubCbOCoQT7alwy+5oirpkqFKnkVSq0p5gZqB63Ea/jx/rws2znokL2qfBaMGW+tJ
	 eL/K+epzS9psNZmre/c5hvdSK41Q//LpyGeZEP6XA6vSvz2MhvfOWOoNp6ueSScAU/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VanyCj11;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gyVOnpZe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C74A606A31D
	for <kvm@vger.kernel.org>; Sun, 13 Dec 2026 13:33:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C74A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VanyCj11;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gyVOnpZe
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD1SVTu4130933
	for <kvm@vger.kernel.org>; Sun, 13 Dec 2026 13:33:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mdUtuFTV89R/E9NFx+/zLBiS3WqAIkAIplUE+DsKgC4=; b=VanyCj11yIKspprv
	BvFXQvrhFnikHEouhibsDidFkG700+t7q2DCdtyNPjjeHl1TyitePEx1D1fRxtkQ
	5QJ8S+ssmFeJEezjWnBzQOPeKyP0gpT21w2pHBMOAAR63uwjenLavtrqV8pXqiAX
	CNQz61tLQKCIm6cWNV5tiYWnTAGs/7KLGlCEhr1cy6etb0r4KzqW2yeY/WtQjF39
	fsg/RvfMDhUMEboqUErxWynUofBo1/hnO0Q8SCNWnQ1/F+ySzzZcbmLrerTD6uMe
	r3u0a9D5Xo/NLLplS2FYzKjwf8WeIhlaDv0XZa8/zGyF95FJ1A3vmU6eh+A0P2XW
	RRO4BA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjntrrc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvm@vger.kernel.org>; Sun, 13 Dec 2026 13:33:10 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f17d4b7486so462570e0c.0
        for <kvm@vger.kernel.org>; Sun, 13 Dec 2026 05:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797168790; x=1797773590; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mdUtuFTV89R/E9NFx+/zLBiS3WqAIkAIplUE+DsKgC4=;
        b=gyVOnpZeJexwJiOwRTLUjG9j+tg4EK9qQXNsCDj9OpPyGvp5xcaOjDQngqTKvgN15I
         V+ihOnWgTrPIvP9xddqH3unX/uVn8HoKRWmGbWgToVAMEbbDCd6T1jHtmVYn92V7cVPn
         PTajTP641OJmHIio7MRhH6YoP6slhXJmRhz7S7ZUp68QCGFszk5cz9PvMWb29T/SW/lZ
         bH8un5v5lWDkfA9fFcm6IzJAbTqwa5r6RD9GwWi9qE0ZtO8yrO0tUcHKuvdv3ELE6gDd
         tdD8W66dJojDbQEnCrbOLZOBaGK6BgMxRFkzt0DCpKAqfo1pn9RXhlhXZ08hwpLN9j/b
         Sf4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797168790; x=1797773590;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mdUtuFTV89R/E9NFx+/zLBiS3WqAIkAIplUE+DsKgC4=;
        b=OJGwD7R6jfJaEslsRqQivJOgPwr2SZj6gLAxGbqopROl40JTX0Vs8stVaeWiG/uD8r
         7plfRmIguiHs93QEMRiHhpLo4EarwX+4axKFU+HX/45THeeMTlqPwyVW5mkTgOtZOpAY
         1LZRbdg5w5UfG+QACMYXxl8SklF5dnXV8rofmlODyX3JgQykerM08NH1WkgiCMIBcBei
         XQ2hP/8TusOx4htQAdv66Y3hVQPWM5IWZkGtWLxGfv0N6Lh4QaECa4DK+7SXJ4vo2+LS
         fwOWSGgZ4X2ibsytw9qvI8kips8v+54qIipQ7Y1ploC2uQorm4Wn9nBdVRwGM9LRsqG9
         8nHA==
X-Forwarded-Encrypted: i=1; AL+hErFB+cD9bVwtqKmVE9Zj8HwPLj67xktGEH4lDr5PlE/k42g32cOOoC5LVJp6g9yo2moCWfI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYiSbaAfDnwBrpsfKrvRvQI9ii9up2X6BgYIwuERWHN4qa9SFM
	DMINUyzApmJoLSM8yyuXSolKmCs5jmJksKB+FIdmUMlmhYJDR5jaYPWtlxJxOchrHKt3IggprFb
	NFujYVr1WQ68/vnL0/IdDkcFwP26SivJUtpb9qgkQFyGOSBoo/+ESzGE=
X-Gm-Gg: AZFdTZfGAQyt/fmVbYuL60phtU2Da30RcCk/XmcJAbDpO6Lk94ihgjhIVG6CMQDesHT
	pFn/tEmwkljEAw+vxuEKQuvRd2Xp/j4So8fprIyrUCKRlx3tZ+FAyIZn3zILUnOsvU4HykBaQJ0
	IpE1dO9MQ+ODnT6LCrrl4Bd6gtDXgOWs8JChkWrA/vjrLCTvB1AQU9bscgxNeGuYd/lSYT3r1Mm
	7rRzGw3uUylH1cAquEeQD6njzMRM71QS2lQ1Ma4URYDtcb4Sx279Ax0fVMM7kiGzlZ38oOo7XNB
	WlaxN7hJSsY5NECEoRvgSZ76cfN9T2hT+pjglyBEn66UuxvpAyJ1A75U44ha4ME73feMdC1coXl
	pFfTTkj5BKZ/jpqkIvddQIqz0Oa4CGumHw5KeKnc04JN465Kw+1JEsqtgp/T5gVNLyqycGFgt0V
	4EqtQ8NwWaBvbNja1W1w==
X-Received: by 2002:a05:6102:5489:b0:7c3:fc96:fbdc with SMTP id ada2fe7eead31-7db8e19939emr1798489137.37.1797168789747;
        Sun, 13 Dec 2026 05:33:09 -0800 (PST)
X-Received: by 2002:a05:6102:5489:b0:7c3:fc96:fbdc with SMTP id ada2fe7eead31-7db8e19939emr1798472137.37.1797168788903;
        Sun, 13 Dec 2026 05:33:08 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a152790sm3700558f8f.5.2026.12.13.05.33.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 05:33:08 -0800 (PST)
Message-ID: <856eef30-917e-4b75-8f76-f5871f2bc4de@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 14:33:06 +0100
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC 0/1] Poisoned memory remapping may corrupt an outstanding
 I/O
To: =?UTF-8?Q?=E2=80=9CWilliam_Roche?= <william.roche@oracle.com>,
        pbonzini@redhat.com, richard.henderson@linaro.org, kvm@vger.kernel.org,
        qemu-devel@nongnu.org
Cc: david@redhat.com, peterx@redhat.com, Eric Auger <eric.auger@redhat.com>,
        Peter Maydell <peter.maydell@linaro.org>,
        =?UTF-8?Q?C=C3=A9dric_Le_Goater?=
 <clg@kaod.org>,
        Zhenzhong Duan <zhenzhong.duan@intel.com>,
        "Michael S. Tsirkin" <mst@redhat.com>,
        Jason Wang <jasowangio@gmail.com>,
        Pierrick Bouvier <pierrick.bouvier@linaro.org>
References: <20261212215858.608765-1-william.roche@oracle.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261212215858.608765-1-william.roche@oracle.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA1MiBTYWx0ZWRfXx1v6V9FBCpNl
 Be8BiqIOOULd6iGfhd18+iTNTtt0Rn2oq6dYXZIBibNnr9trcQgrj4Jf716ZHRcC1BIXnNcVkRG
 fsKPL9B2yS6R7acLifm9wZJ2pWjGJJ3HkvSd1nXCbyxmslzDFaGEl4spfgAZt2dx765ffgWrCgN
 YNCd50+xRoQG/mcS/CgLyhI7sqQ/Z+hVCmLQV7tv7vjkGMSpkxzOGYoNIK59K6c4Z9Nds4GOjbQ
 FCX533sxGh2lUSwS5lEJs4jl8aHja/vftZ5ANf2sQxAhAJUQfdOxcN346viLLgW/Nbg6FQ2WAvn
 Douu+rNyrJyAl/SABcs/WMA6TsISHS9/F3wX+mU442aRMHX57M6+9+kf1SkWl4kyDLKcBqNvniR
 kd7KQGhKWIfn3BXN5LRV6/Q7tE7f9+ABGYWfJnwcNTJ6ogdVrvWuCNZSTynaGLNtA6GEt8e7VQ+
 kyyyikiew3mpV6j0ApQ==
X-Proofpoint-GUID: h2wk7SjH6QgyfvirF-Q7edpLRhUov_YC
X-Proofpoint-ORIG-GUID: h2wk7SjH6QgyfvirF-Q7edpLRhUov_YC
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1e9e96 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=20KFwNOVAAAA:8 a=yPCof4ZbAAAA:8 a=UeGNllAFFQjrw74PPXgA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA1MiBTYWx0ZWRfXxANu3THPAyQ8
 CzzcQDkKOW7Nv84e5zdGfrQBlj+dHw+UQyQivCF1mYg5SFyAsZUctWl3X5UAk7L8Uy4IJZ1WQQg
 GoU8nxJODwji+gE/UYszYcd2twmh5G0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130052

Hi William,

On 12/12/26 22:58, âWilliam Roche wrote:
> From: William Roche <william.roche@oracle.com>
> 
> Hello,
> 
> I think I have identified a possible corruption bug on the VM reset
> phase when the VM has a poisoned memory page, and I would like to
> have your feedback about it:
> 
> When the VM memory is impacted by a hardware memory error, Qemu tracks
> the poison locations, and is able to replace them with a clean memory
> page on "VM reset". In other words, if the VM is rebooted, the
> poisoned locations are replaced with new pages, calling
> kvm_unpoison_all(), so that the VM can run with its full capacity
> after the reboot.
> 
> The sequence is currently:
>   main_loop_should_exit()
>      pause_all_vcpus()
>      qemu_system_reset(reason)
>          pc_machine_reset()
>              qemu_devices_reset(reason)
>                  kvm_unpoison_all()
>                      qemu_ram_remap() for each poison entry
> 				[Discards/replaces the affected memory]
>                  resettable_cold_reset_fn(sysbus)
>                      device-tree reset traversal
>                          virtio_pci_reset()
>                              virtio_bus_reset()
>                                  virtio_reset()
>                                      virtio_set_status(vdev, 0)
> 					[backend stop]
>   
> For vhost-scsi, that backend stop path is:
>    vhost_scsi_set_status()
>          vhost_scsi_stop()
>              vhost_scsi_clear_endpoint()
>                  VHOST_SCSI_CLEAR_ENDPOINT ioctl
> 			[Kernel disconnects the endpoint
> 			 and drains outstanding I/O]
>              vhost_scsi_common_stop()
>                  vhost_dev_stop()
>   
> For kernel vhost-net backed by TAP, it is:
>    virtio_net_set_status()
>          virtio_net_vhost_status()
>              vhost_net_stop()
>                  vhost_net_stop_one() for each queue pair
>                      vhost_net_set_backend(fd = -1) for each queue
>                          VHOST_NET_SET_BACKEND ioctl
> 				[Kernel detaches and synchronizes
> 				 backend I/O]
>                      vhost_dev_stop()
> 
> As we can see, Qemu starts to pause all vcpus, so that the system is
> "suspended" while we replace the memory.
> But Some IO subsystems can continue to perform IOs even when the vCPUs
> are suspended.
> This would be the case for example with vhost_scsi and vhost_net or
> VFIO.
> 
> But we can notice an ordering issue: the devices reset callback is
> executed ater the kvm_unpoison_all() call.

I haven't looked at the patch, but this description reminded
me a similar issue Eric fixed wrt reset ordering rules in general:
https://lore.kernel.org/qemu-devel/20250218182737.76722-6-eric.auger@redhat.com/
Committed as e39e3f8b8dea (with symptoms description). It seems
a related precedent. Widening Cc list to developers involved with
Eric series.

> A pending IO operation, referencing a memory area could still be
> performed after the poisoned memory is fixed/replaced/remapped.
> So imagine the case where this pending IO would take data from the
> poisoned page location:
> 	- Before the remapping, this IO would fail (the failure
> 	  condition depends on the hardware/software stack used),
> 	- but after the remapping, the IO could be reading data from the
> 	  clean page replacing the poisoned one.
> 	  Getting its data from a valid blank page,
> 	  and leading to an IO corruption !

Note while looking at RAMBlockNotifier ("system/ramlist.h"), no
callback for remap exist so we can not notify it... Can it be an
issue with VFIO IOMMU after a reset/remap, CPU would use a new page
but DMA still access the poisoned one?

> Note that I haven't been able to create a test case showing a corruption
> with this possible race condition.
> 
> 
> The reset callback of a device stops, drains and reinitializes the
> device.
> 
> So I'm suggesting to force a drain and flush of the block I/Os before
> the page remapping only in the case where a poisoned page needs to be
> replaced. And the reinitialization, loader and ROM restoration continue
> to be performed after the memory replacement.
> 
> The attached Patch forces a vm_stop before the memory remap, takes note
> of it, and calls vm_prepare_start(false) to trigger the VM state-change
> and prepare the VM to resume with resume_all_vcpus() (only if vm_stop
> was used).
> 
> Could you please let me know what you think about this possible tiny
> race condition and more importanly if my fixing approach is correct ?
> 
> If not, would you suggest another way to protect I/Os from poisoned
> memory reset on reboot ?
> 
> Thanks in advance for your feedback.
> William.
