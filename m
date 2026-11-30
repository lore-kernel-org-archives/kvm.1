Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052963;
	b=KICLfRgvf5dEEzxbsMTlQQSlLBeNh1NiQUbm/C/AO7++Wy/EZqiwZv11ME7wjTkaKtvL
	 gjXbQBbErG6LWOizjdEB1o+lvkoJkhJ2TPNIP8v9YSkn8gjPjXBO4u2FLxcMyQ+RZr22H
	 RtugB5uynRh2LIJIrrmnQi/6QC2jpLOaj9PfC7QKnl731RdYrXvt00flOpTNdTdSZv4DI
	 OiLftJzg0kEWQt6z+NFQWeYH8lUlEjbSFvRonuJQL6IA8e00LiTEJzlVVxHdBoDrMG7C7
	 Q/VxG5vIoU00SCqbTs2hgHLAQHSj28va4+pbLVrgoCzyKwOOVmEVnRw+6uXWHFMsycw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052963;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aHzH9kB5DMEQVLKJAMWsFbhdd1dYL0H04lY4SAL9z0E=;
	b=0u2IZeOOuC72e67FTmafyXlIrZoLi/jhreg6IXHd0ihGhEk9GYyvLmnIQ2NODahBktSZ
	 796XGwjJIwPfpw6ndMKoFx0tv8xzJ9TsryMqlTvzGGJuINM6Y5u/LrpR2VEqOlhsWARUl
	 6c6tuF8EknCCQ6RMVyA5gh0u6dnV9UYXUlvF0Ncbahw2vGQzOY2yTwdV0LNUQYFmnB+ST
	 Bgmr9pOcGrojRKkqRWiTxRHdlsoYZHajGm/M2vTEqPAcEACfqL6zxjLWO3jxkRCulsp8y
	 cCPgT67W7vLspNcdvnifPum27bQ8YS5NEwfCYeJohFlj2uIOJvRmIDtnARIdDOVV5iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qs8xtZgv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hghO/npH";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A6A606A320
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 15:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0A6A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qs8xtZgv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hghO/npH
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8DgG1056878
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 15:36:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aHzH9kB5DMEQVLKJAMWsFbhdd1dYL0H04lY4SAL9z0E=; b=Qs8xtZgv3oucQ3y2
	pYoOlzSs/t9yEa1o8HPOu3sA0GIDuQYuKueW+pRb2FohliMr4sLhuTXo/G/O9otv
	UDkqCuArqoFSu9iTLcw5hTqmRpP0/dwFY1Km3AVnhozN3Mnx/Hy2RteJwJxzXCyj
	y6PC/ydLsMJpO/sbUeW3Lh+FHXy2q/9oqkm228jcz0UDERtec7t8F1xkD8Mxvo+r
	iDRfRqhZGztCy0IyhwxIwU1rK7SK1hKeBbKTmhZK3hS/14xXb4YyXeAWSuPhHq7i
	NtvkYUL4M1V26OeJc9kwvdqfB4z1Kdt5YGvmWE2MRIulmhzLb+5G3HI5KBeJvOnK
	DdHVKQ==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrhyvm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 15:36:01 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b2fb1f981fso131710707b3.0
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 07:36:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796052961; x=1796657761; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aHzH9kB5DMEQVLKJAMWsFbhdd1dYL0H04lY4SAL9z0E=;
        b=hghO/npH/aIHNu+CSNLf3X8EkCZ2NvFTyoC32UyZb46iVB+fqQetoHz8N4MKAZH1kC
         fo+uH+7YO7dhsk0W8aWaURnKRBWO67BabL3tVsASYwJIXgY38G0+brcqMNo3u/I6dCWY
         Ckmw+0BMmjUObYwHejoutUiZwjXd8b3T30yP2hzXZi30doABBsQo3GSq0PvHuvBi54e2
         4zvsKxFRkWbF5SQXJnSOGopmEmBrdBH+aYlApS++IqNc+qUsH8eiB8mptB0kkl8hFzZ+
         4ma0W2zRKKyRtCR9k+DZOQFbX0QGNrA4wWTtCTENHFnC/6JPThuYnZo6BKuCs252dMpX
         k2sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052961; x=1796657761;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aHzH9kB5DMEQVLKJAMWsFbhdd1dYL0H04lY4SAL9z0E=;
        b=sSMC/1e2d+7USEoiQXmPMF/Mrj8qapXFsphMLeWkyS5o1xCEHUt+l0MoX/Vvg+uTTD
         46uyzYDw+47Mkvel3g5Rvy8C62w3NVMTrHuEJfijIPR1wF7JsijrL6+llmJypWydB3gm
         pemj/w4PyyOHPRLwJHj2CBCMZmx/5Sqku4b1+r9JznwdQe0bXnw9JgDhczOkvK8jjR5d
         JgjofjOgkWLvZE1DFOJzzx53IcOhH3IbbKUcK77VgKLH6v/98L3R5tO7p77u89Yti6+q
         ex9DLFkJeKXL1mlqFCGrItN8QxvfJN6r15FWWs5q8ZTPW/6t8A8rDFP7LXwTXJqvBgio
         UtjA==
X-Forwarded-Encrypted: i=1; AL+hErHl41FG9mpO3DTxKruROriT8GzteGOZzRxK/AOXtUJrQ34R+zqgemXJVjhUkisN1CEeVDg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+wA9fm/NwFfwub8n20mmsO6OgUjYPLUvNC9VJa/jL6i5AHp20
	pzuNVpARMaswiNvr2nNbipmx3iA/9lbtv1S7dqO4Ohrqc35vEHYv0grHwM6ACxSTzfqofKmISOt
	CsTQkMlJOvq8mbMkw3QhPiNIgtw1hsgpqB3yuIX8fqiWiBqlx4kYFCdw=
X-Gm-Gg: AZFdTZc0hSvE1hPUxfkHODI7wplIvtM885ZOpTJIA6S5iQx0QkHCEdm73liHXGXnEii
	EdEVj3lQBNxEewYoGAxIhZsDeoJc8TSTh0zQnx51V0CiDjHRjC4XVHPcsRu91/dlef1kNTQDBn0
	TNt405sYKhVGqKRF/1RC2Q7lXenPEnjX8cfQj2DiBNviOUAiLzYilUOSU/bZTREBrX/muOdPwjf
	V7QscQ1XSj4zs3W62dEAuIGJDBt5vtldX60F+kwrjuhq3La2mCx8hSDV8/JZfjFJSdj6EHpLXY/
	JR2kC/s5nTUP+eCzlRp4hkXzHP0VO4guKNdQ6SpgrFO9J8pzvwPKZu56Tlyom11qUdh5Yay9VzV
	Nw4KJYFR36XE5K/4mU7t3XZ7HhnYn3ekyPvaIhODn6VEDeg6IUG5mtA6IUVwjpsiqhfsg5nXxyx
	pK+bkRgrv1DdpJ08x+6C0MEMEvg8+8BDA=
X-Received: by 2002:a05:690c:dc6:b0:8b4:dc5f:a85a with SMTP id 00721157ae682-8b52051ccebmr148871647b3.63.1796052961038;
        Mon, 30 Nov 2026 07:36:01 -0800 (PST)
X-Received: by 2002:a05:690c:dc6:b0:8b4:dc5f:a85a with SMTP id 00721157ae682-8b52051ccebmr148871137b3.63.1796052960326;
        Mon, 30 Nov 2026 07:36:00 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr. [80.9.105.32])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b33a596f9csm35955926f8f.12.2026.11.30.07.35.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 07:35:59 -0800 (PST)
Message-ID: <49dc9367-034d-4370-bd02-7d3a92c17795@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:35:58 +0100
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
Subject: Re: [PULL 00/21] xen queue
To: David Woodhouse <dwmw2@infradead.org>, qemu-devel@nongnu.org
Cc: xen-devel@lists.xenproject.org, kvm@vger.kernel.org,
        Paolo Bonzini <pbonzini@redhat.com>,
        Peter Maydell
 <peter.maydell@linaro.org>, Paul Durrant <paul@xen.org>,
        Stefano Stabellini <sstabellini@kernel.org>,
        Anthony PERARD <anthony@xenproject.org>,
        "Edgar E . Iglesias" <edgar.iglesias@gmail.com>,
        "Michael S . Tsirkin" <mst@redhat.com>,
        Richard Henderson <richard.henderson@linaro.org>,
        Marcelo Tosatti <mtosatti@redhat.com>,
        =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
        Jason Wang <jasowangio@gmail.com>,
        =?UTF-8?Q?Alex_Benn=C3=A9e?=
 <alex.bennee@linaro.org>,
        Hui Peng <benquike@gmail.com>, Mark Syms <mark.syms@citrix.com>,
        Feifan Qian <bea1e@proton.me>, David Woodhouse <dwmw@amazon.co.uk>
References: <20261130143619.219423-1-dwmw2@infradead.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261130143619.219423-1-dwmw2@infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MiBTYWx0ZWRfX+OVZeFmlMiuU
 o5jCKrROhCu1ams0cU64OOb5gxWxZjWkaW5fR9siO8owY9QDLsRyL6+Beiv0Q8gHcB96XCKGP5J
 v8axd6IkGUjgTasslqmUkLi+VbtQ/CrWJlWvKEf27+nYX6zPdgCWP7YWuFCNDm1Fhb4ABMZr2O5
 hi+aSod+JALP6GueRkrop9vK+su3bm2bPXCqMlo1+rL6iIizWNtUBZTQra0EzxqfvXvcQuWYi/F
 BJSozHovxnoRkae4g4TD+2wdZNTd85UGoDtQCi0Zzhqd1+1l1gG6GZOdc9fL/hN1NzH1I3NhqIR
 yGh1qwdLDBoTEzpCqkd5zcX9Tqa1zhQdcsnKxt8tiDCJQbjMbO0NaCqQr32SRRHAC13TI35Zfkd
 0JRt86FxrzreryU8xEs7/PX8S4nAiUG0IXI54++/ASZZuOV0MtlvgJt1rmvEswEKDQ8QxROfsMi
 ql690NzjSYjx4tR87JQ==
X-Proofpoint-ORIG-GUID: eieDixI89xV0uGsCT5kxxQ1m-JpjuW_o
X-Proofpoint-GUID: eieDixI89xV0uGsCT5kxxQ1m-JpjuW_o
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d97e2 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=p0WdMEafAAAA:8 a=VwQbUJbxAAAA:8 a=JfrnYn6hAAAA:8 a=pBOR-ozoAAAA:8
 a=ybZ21GXEuUM7c93FlmIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MiBTYWx0ZWRfXw7LRwECuTV0I
 spNKKMJqdD3hWTiqMxp8SXVBuU/2BCWmSc0iZZFIlW53GPLR+TYxs19vCTs9JXlrE4oHfUzRbT+
 HnkhB87CFuLSc+3FfD7FsM+Wc3K5M0M=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300062

On 30/11/26 15:35, David Woodhouse wrote:
> From: David Woodhouse <dwmw@amazon.co.uk>
> 
> The following changes since commit 9cda597a1a3903d090e8e55e23f5b8a859da88ab:
> 
>    Merge tag 'pbouvier/pr/fixes_11.2-20261127' of https://gitlab.com/p-b-o/qemu into staging (2026-11-29 13:42:36 -0800)
> 
> are available in the Git repository at:
> 
>    git://git.infradead.org/users/dwmw2/qemu.git tags/pull-xen-20261130-1
> 
> for you to fetch changes up to 48dd923e01abb4afd56dda31596455df5c5888a6:
> 
>    hw/i386/kvm/xen_evtchn: Allow unmapping an emulated MSI PIRQ (2026-11-30 13:50:20 +0000)
> 
> ----------------------------------------------------------------
> KVM/Xen fixes for 11.2
> 
> Round up a bunch of open tickets in time for the 11.2 release. As noted in
> https://lore.kernel.org/all/20261124232247.23169-1-dwmw2@infradead.org/ I
> used AI for almost all of this. I was hoping the policy change would go in

Should these use the AI-used-for: tag?

> first, but I'm offering these for inclusion in time for 11.2 anyway.
> 
> Most notably, this fixes:
> 
>   • CVE-2026-61403: xen_xenstore get_req() copies a full header length
>     regardless of how much was already consumed, so a guest feeding the
>     header in two parts overshoots req_offset and the next length
>     calculation underflows: a guest-controlled linear heap overwrite.
>   • CVE-2026-123069: the per-vCPU Xen timers survive ACPI ejection of
>     their vCPU, with the freed CPUState as the callback opaque.
>   • CVE-2026-123070: PHYSDEVOP_eoi and irq_status_query index the PIRQ
>     tables with no bounds check (OOB read).
>   • CVE-2026-123071: the xen-console output trim underflows when the
>     frontend sets a small enough 'limit' — up to ~2 KiB of
>     guest-controlled bytes written *before* the buffer.
>   • CVE-2026-123072: xen-9p-backend re-reads the guest's ring indices
>     after validating the request, so the iovecs can reach up to 1 MiB
>     past the end of the ring mapping (OOB read, disclosable via Twrite).
>   • CVE-2026-123074: grant copy segments weren't validated against the
>     page size. I don't believe this one is guest-reachable in-tree
>     (xen-block already bounds its segments), so this is hardening to
>     match Xen's GNTST_bad_copy_arg.
> 
> ----------------------------------------------------------------
> David Woodhouse (21):
>        hw/xen: Fix partial request header handling in emulated XenStore
>        i386/xen: Don't resample GSI when per-vCPU upcall vector is in use
>        i386/xen: Free Xen vCPU timers when a vCPU is destroyed
>        hw/xen: Publish backend features before setting state to InitWait
>        hw/i386/kvm/xen_gnttab: Fix error handling in xen_be_gnttab_map_refs()
>        hw/xen: Validate grant copy segments against the page size
>        hw/i386/kvm/xen_evtchn: Validate PIRQ numbers in physdev operations
>        hw/i386/kvm/xen_evtchn: Fix off-by-one in do_remove_pci_vector()
>        i386/xen: Don't inject event on invalid port in qmp_xen_event_inject()
>        hw/i386/kvm/xen_evtchn: Reuse existing backend port in find_be_port()
>        hw/i386/kvm/xen: Don't leak gnttab handle on reset
>        hw/i386/kvm/xen_xenstore: Apply offset before truncation in xs_append_strings()
>        hw/char/xen_console: Fix buffer trim when size exceeds twice the limit
>        hw/9pfs/xen-9p-backend: Use validated snapshot for request iovecs
>        hw/9pfs/xen-9p-backend: Validate the request header size field
>        hw/9pfs/xen-9p-backend: Validate frontend-supplied connect parameters
>        hw/9pfs/xen-9p-backend: Close event channel handle on disconnect
>        hw/net/xen_nic: Bound the TX and RX rings' producer index
>        hw/xen: Bound the rep count of PIO and MMIO ioreqs
>        hw/i386/kvm/xen_evtchn: Hold port_lock for whole of bind_pirq_op
>        hw/i386/kvm/xen_evtchn: Allow unmapping an emulated MSI PIRQ

