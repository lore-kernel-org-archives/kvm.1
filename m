Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800501;
	b=HosSd/C9dBc2VJHRnx3L/7BnQgWXNXS6F/3nCM15RUrN6EsvU2nWS5QJBgZKEAEr3GNp
	 A5OeehCoq4aXC3ICelDmPHiHz0ToacXW7SGQURwC8llGTeSZH3ChXNfOdvxCPcQS9mZGa
	 8JEq4F/Fx2a3hMll1lstr5Tbsl/CFI8Ebu1glj4F1FWhAbjrLz3gg08tbzMjLrAN2vMrN
	 qbSlXkg7fvPItW52ldTbTjNT6vIGUGhBRAzP8QtrhFvay9/a1VFLyl53NyJ8vEg4Tx7uq
	 0ChWAhX4OcMe4k2bLrNHfAD1/5QPCLz0CgaiLegDaXflBGNFdEpG8ig9RsCgFWEBooA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800501;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:Content-Language:To:Cc:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HlpBW9LuhJgKC3wgtyAXmiXHTCCpDuH4U4cF0Dmf2T4=;
	b=K3zRWGQD+ZQx6USoJAzm6vSYq91xK5N4YvqUXq4WU0cf8fFaEVplQX2OjgPdRjOBQ6oa
	 +VGeLE6UQXsObP+7zVA6ufMCnIFwd6mobvBUO1fiqBHOXfdjuFDiPgbylaKP/Zqjjkktl
	 FF/4b35vTGjdHKCsFDozrk3pNJw3Ic79+HNNLZ3f4+nLH0oH3ZLQLRKGLYk4yvT7+j8GC
	 nP6fOtZTd8FCXmjtvRbSoTrKxHFGTuvvfRoKA9eamv4/db57LWgeEHiKXt6M5fvr5ZJ5L
	 m4Fr6GUqkWu7t/0CQw4uKlE1HcYCrBiEzyNTRCEQH71Gv00qRt6kfe4FQZGVlDkEEgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JDTt8I06;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lj1DnAJc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB00A606A31D
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 07:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB00A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JDTt8I06;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lj1DnAJc
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94kDCx1910478
	for <kvm@vger.kernel.org>; Wed, 9 Dec 2026 07:15:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HlpBW9LuhJgKC3wgtyAXmiXHTCCpDuH4U4cF0Dmf2T4=; b=JDTt8I065eEWBbqz
	Z6KfPBTdsDWkaVBH089LC4/S2bOcuwhiMCNNAgqEvNwTJ+H1h3fvIAb4yFxovLmr
	IfXBJWnrigcg9FpsS+bsOxIHYHhj3ckZe4PqAaHpfIA9MGCEvYxwCRV5gteq+dst
	mTEBKabwgKRf92/N4TofvbXMJT4WXKJSKvuuMEO3ZT1qUn/9oXEDvkF2ad0+KOsX
	VuG4mCEbGpOLgxMncxA7aa/w18jOTc9ltFuov+ZQ1V26C++1O1ue0xLQuehOlhEH
	oar40lGhzXWAGngs0/gU6u3T3SBSJa6jlArFsZYkjXR+IcZ+sq4Bsq7hlL7qChBN
	WjlRTg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf225bd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 07:14:59 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99e171e35d7so142212241.1
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 23:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796800499; x=1797405299; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HlpBW9LuhJgKC3wgtyAXmiXHTCCpDuH4U4cF0Dmf2T4=;
        b=Lj1DnAJcVhtF2s+MkvegI7gRpLgdj/qKzuQHphBJih3C2Jjug6k5P/nxS4k3H6GNn+
         5UUEE55OUyNinTAVnR6XVJrie1b8jiwcYbYj0AMkpQf5GaFqZSRbIER5Xq/886VPNN2i
         jbzBsGXj3xAlxW0ydEngtAMlBVazEik/Al6Pgn2lNeCX6us/bG+lwDMLqZHWXUvephbB
         QUme11taKi2fkE85fFh7RY+rtCD6xbIy9crVzyGK2+j61/QK5hmzYsZ4xfg1KwxID9f3
         9tsGpdwVZ7fJd3pARWGQ2EFyGjROUZMN6O97heku7hbU5pLSHe8rNGCdDxHYLL1XDKvI
         egxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800499; x=1797405299;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HlpBW9LuhJgKC3wgtyAXmiXHTCCpDuH4U4cF0Dmf2T4=;
        b=RhqZ98zRupU5Ec3dimKLh30XJMCw59T7rAHWN99G3sRCZ4jyibilRuxK2qfjfh4zMW
         sMwF4ALb1B42qooBUrqSqM618VhE+zYa1giIgQUuBV7qYYrxMqp8KYFdW4/NR0RQP44C
         QisFZRQo4K2j4dhveDlLlpBDi6QdBz/1Y1ubDkJRNEDSUYYpXOqcrRjOH7rOPBRTnf1X
         e3FFxjrEsPimdczxd/Jeag+vr1qVTGXtYoY61mGN/C+MHzqGkq1d/p443d7i35Y+UjKX
         Vgc8pZk6SwSOuw3JkVc/NK86RpfnAWLQHErRFFpTtcxc8F30s679IcqTgPTbjehR198n
         e9Lw==
X-Forwarded-Encrypted: i=1; AL+hErGO9j5HeJcUpKQBsi8VFGkheuWcsuOINW+FAbWYPNjwg+QWXQNngarR1mGIiZJ45zpCzZw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYTos6/6YxWpSmKYdR8xB0UK1uYQErTX5e02z5d0aNkif7y+qI
	lyieu64aZo1B7GYaf7eLQftKB9Qco9iMZG6mXoZdrI+Xs+nr+4cF4foGFaIeodkQpUv5trOYW9d
	QTaKWB64T2Bn2ubayqvAkrWCRMgq8d3VD7PAYJ2zdVoJqUAq+cZK1xXk=
X-Gm-Gg: AZFdTZeiI9MMkiffT4onEYDHyh5+Aa0rHRoccexvuOYIgcFMlfTapYOgvREHzPbVfMy
	z7bzLJn2bUj/sWwb+W29rZ6EukF3ymq7+jAYCSVbXckQFExDEUMTUXcF6ZkBMrpO+s/rAmW1OSr
	ryLy7E1su+kR9HrZFsFTQZ6XXYFkCB/NZeueZR9Iw4kxxufXUHlDipsVOgaorDUSXSvMROdhTi9
	41pTeDIRgr+NMTNq48hKq+iSegrgL/mDi+MVJcRz3neC4ODNjGeQ41NBAUGh0BAjNCcKOrr90LX
	rDcSjGRn8KA3UWjFc1DVYjY3w40HZzqQyZhl+Igw31tbazztMpekfkV+4WdVsyie7x38k/YtvbU
	tAibxvkbxn5ybxL7ldyUAW5mDHKkwjN3+0k8hB0CWiEnEDKUW+nCVYP0lfaQZ7IC2DGhc0kjfhW
	QyEHqgog==
X-Received: by 2002:a05:6102:419e:b0:7db:2e75:9da2 with SMTP id ada2fe7eead31-7db48f63de6mr651704137.26.1796800498018;
        Tue, 08 Dec 2026 23:14:58 -0800 (PST)
X-Received: by 2002:a05:6102:419e:b0:7db:2e75:9da2 with SMTP id ada2fe7eead31-7db48f63de6mr651676137.26.1796800497368;
        Tue, 08 Dec 2026 23:14:57 -0800 (PST)
Received: from [192.168.69.201] (pmd666.hd.free.fr. [82.67.153.177])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5a66sm4281189f8f.10.2026.12.08.23.14.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 23:14:56 -0800 (PST)
Message-ID: <a8ddba10-bcf9-43bb-bfeb-0c8241ff807d@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 08:14:54 +0100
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
Subject: Re: [PATCH v2] pcie: block DMA access to ECAM
Content-Language: en-US
To: "Michael S. Tsirkin" <mst@redhat.com>, qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
        Richard Henderson <richard.henderson@linaro.org>,
        =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
        Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
        Alexander Graf <agraf@csgraf.de>,
        Peter Maydell <peter.maydell@linaro.org>,
        Pedro Barbuda <pbarbuda@microsoft.com>,
        Mohamed Mediouni <mohamed@unpredictable.fr>,
        Zhao Liu <zhao1.liu@intel.com>, Roman Bolshakov <rbolshakov@ddn.com>,
        Phil Dennis-Jordan
 <phil@philjordan.eu>,
        Reinoud Zandijk <reinoud@netbsd.org>,
        "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
        Palmer Dabbelt <palmer@dabbelt.com>,
        Alistair Francis <alistair.francis@wdc.com>,
        Weiwei Li
 <liwei1518@gmail.com>,
        Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
        LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
        Chao Liu <chao.liu@processmission.com>,
        Ilya Leoshkevich
 <iii@linux.ibm.com>,
        David Hildenbrand <david@kernel.org>,
        Cornelia Huck <cohuck@redhat.com>, Eric Farman <farman@linux.ibm.com>,
        Matthew Rosato <mjrosato@linux.ibm.com>,
        Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
        Artyom Tarasenko <atar4qemu@gmail.com>, kvm@vger.kernel.org,
        qemu-arm@nongnu.org, qemu-riscv@nongnu.org, qemu-s390x@nongnu.org
References: <1e5513374ad5a11502dec507f626a24325ec23ae.1796772056.git.mst@redhat.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <1e5513374ad5a11502dec507f626a24325ec23ae.1796772056.git.mst@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: h1zs6h9GOxkedzYxuzYMmaON3lZF7TS5
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b18fff3 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=p0WdMEafAAAA:8 a=20KFwNOVAAAA:8 a=-ShGp-BuACxFqr23r4cA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: h1zs6h9GOxkedzYxuzYMmaON3lZF7TS5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNSBTYWx0ZWRfX6hPjsaS/hnLH
 eowAYYfAsj2EIz1uLgpAhjD/798L2T5F/Nt+X/6nRWoxxQt++4TMpXo3WaV2rai4oph8MOCb9by
 3eyueNm4Zuj/YbC3pD2fe/Bz1Uf8eFRQfpamnrTeMuo/qKpkYYytaIj6ZKbiXhZ3HkSxdYJ5yLg
 0oLKcVubpqXCBA7OvksVs21ysDXCTt4fqCIR4ryw6DFnfjwCYv2rDARtFp61u7PvuQogmrjf/U4
 oiZau4ZwORhT28XZPCNkrXT/b+YOGCsMK4jm3p8JQFXsB7KVmkyrtrf8GYlNnqg+U24qp3wKOSE
 dfcf3ttdWP/HneRrUR56zNXxiYjP5UJSmoAOEPHK+1Vav/ae9X2Z0vrTfwIZIuEpaS8PN7xPmsl
 GKrwqDTz0FqbBG40vzW7swwFT/l70NZ9oL6y+SAh4FubL7rTjtwJi0Z/dj3YEg9W6TmzSal+TpM
 Yswzdb+WfxcBP5nSJfQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNSBTYWx0ZWRfX+tI5cxnPuswV
 3pnwV0Pgo0R9c7OKhLdvWKelxT44aFU2eAclCj3rMTl0yLOOKbx3XTQ4SkW8hPFrEEdnN7tU5/3
 FZG6Wpd9PIEosl+Q2wVWec+tJGziCL4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090025

Hi Michael,

On 9/12/26 00:23, Michael S. Tsirkin wrote:
> PCIe devices normally should not be able to target the ECAM with DMA:
> the PCI express spec says things like (emphasis mine):
>      For those systems that implement the ECAM, the PCI Express Host
>      Bridge is required to translate the memory-mapped PCI Express
>      Configuration Space *accesses from the host processor* to PCI Express
>      configuration transactions.
> 
> But in QEMU, the ECAM is just MMIO, and QEMU is using same access rules
> for devices as for the CPU (esp when no IOMMU).  Thus, any device that
> can issue a memory access can corrupt PCI config, triggering things like
> reset,hotplug etc which we never envisioned to be device-triggerable.
> 
> To fix, add is_cpu flag to MemTxAttrs, make CPU accesses set it, and
> make ECAM reject accesses without it.  This way, device accesses to ECAM
> fail like they do on real hardware.
> 
> Fixes: a9f49946113 ("pcie_host: pcie_host: introduce pcie_host to handle MMIO for pcie extended config space")
> Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/4895
> Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/5140
> Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/4521
> Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/4522
> Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/4088
> Message-Id: <f43e22af81d1f9d88df0a5172df08ac51e6f8d5d.1796751647.git.mst@redhat.com>
> CVE: CVE-2026-144214
> AI-used-for: code
> Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
> ---
> 
> Changes from v1:
>   is_dma->is_cpu + set it on all cpu paths
> 
> The patch is much more intrusive now.
> Let's see what Peter comes up with, before we
> decide.
> 
>   include/exec/memattrs.h       |  3 +++
>   include/system/dma.h          |  1 +
>   target/i386/cpu.h             |  3 ++-
>   accel/kvm/kvm-all.c           |  5 ++++-
>   accel/tcg/cputlb.c            |  1 +
>   gdbstub/system.c              |  3 ++-
>   hw/pci/pcie_host.c            | 17 +++++++++++++++++
>   system/qtest.c                | 26 +++++++++++++-------------
>   target/arm/hvf/hvf.c          |  4 ++--
>   target/arm/whpx/whpx-all.c    |  4 ++--
>   target/i386/hvf/hvf.c         |  2 +-
>   target/i386/nvmm/nvmm-all.c   |  4 ++--
>   target/i386/whpx/whpx-all.c   |  2 +-

HW accels make sense to prevent security abuses.

>   target/microblaze/op_helper.c |  4 ++--
>   target/riscv/kvm/kvm-cpu.c    |  2 +-
>   target/s390x/diag.c           |  4 ++--
>   target/sparc/ldst_helper.c    | 20 ++++++++++----------
>   17 files changed, 66 insertions(+), 39 deletions(-)
> 
> diff --git a/include/exec/memattrs.h b/include/exec/memattrs.h
> index 52ee9552491..b0d22e6b185 100644
> --- a/include/exec/memattrs.h
> +++ b/include/exec/memattrs.h
> @@ -48,6 +48,8 @@ typedef struct MemTxAttrs {
>       unsigned int debug:1;
>       /* Requester ID (for MSI for example) */
>       unsigned int requester_id:16;
> +    /* Access by CPU (as opposed to device DMA) */
> +    unsigned int is_cpu:1;
>   
>       /*
>        * PID (PCI PASID) support: Limited to 8 bits process identifier.
> @@ -78,6 +80,7 @@ QEMU_BUILD_BUG_ON(sizeof(MemTxAttrs) > 8);
>    * from "didn't specify" if necessary).
>    */
>   #define MEMTXATTRS_UNSPECIFIED ((MemTxAttrs) { .unspecified = true })
> +#define MEMTXATTRS_CPU ((MemTxAttrs) { .is_cpu = 1, .unspecified = true })

I'm confused because now the MemTxAttrs IS specified... I guess
I rather MEMTXATTRS_UNSPECIFIED for unexplicit MemTxAttrs, all
the rest shouldn't need a initializer macro.

>   
>   /* New-style MMIO accessors can indicate that the transaction failed.
>    * A zero (MEMTX_OK) response means success; anything else is a failure
> diff --git a/include/system/dma.h b/include/system/dma.h
> index 82e7ad54374..c1e5652716a 100644
> --- a/include/system/dma.h
> +++ b/include/system/dma.h
> @@ -84,6 +84,7 @@ static inline MemTxResult dma_memory_rw_relaxed(AddressSpace *as,
>                                                   DMADirection dir,
>                                                   MemTxAttrs attrs)
>   {
> +    attrs.is_cpu = 0;

OK. Even, GUEST_ERROR if attrs.is_cpu set then clear? Or assert clear.

>       return address_space_rw(as, addr, attrs,
>                               buf, len, dir == DMA_DIRECTION_FROM_DEVICE);
>   }
> diff --git a/target/i386/cpu.h b/target/i386/cpu.h
> index 3945e90371b..a23d9559325 100644
> --- a/target/i386/cpu.h
> +++ b/target/i386/cpu.h
> @@ -2898,7 +2898,8 @@ static inline uint32_t cpu_compute_eflags(CPUX86State *env)
>   
>   static inline MemTxAttrs cpu_get_mem_attrs(CPUX86State *env)
>   {
> -    return ((MemTxAttrs) { .secure = (env->hflags & HF_SMM_MASK) != 0 });
> +    return ((MemTxAttrs) { .secure = (env->hflags & HF_SMM_MASK) != 0,
> +                           .is_cpu = 1 });
>   }


> diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
> index d79eae58df8..ecd31a52982 100644
> --- a/accel/tcg/cputlb.c
> +++ b/accel/tcg/cputlb.c
> @@ -1149,6 +1149,7 @@ void tlb_set_page_with_attrs(CPUState *cpu, vaddr addr,
>                                hwaddr paddr, MemTxAttrs attrs, int prot,
>                                int mmu_idx, vaddr size)
>   {
> +    attrs.is_cpu = 1;
>       CPUTLBEntryFull full = {
>           .phys_addr = paddr,
>           .attrs = attrs,

I'm not yet convinced about TCG. It isn't in the security boundary.

> diff --git a/gdbstub/system.c b/gdbstub/system.c
> index 8a1cdb11db3..29bfa775470 100644
> --- a/gdbstub/system.c
> +++ b/gdbstub/system.c
> @@ -459,8 +459,9 @@ int gdb_target_memory_rw_debug(CPUState *cpu, hwaddr addr,
>                                  uint8_t *buf, int len, bool is_write)
>   {
>       if (phy_memory_mode) {
> +        MemTxAttrs attrs = { .debug = 1 };

OK but distinct preliminary patch.

>           MemTxResult res = address_space_rw(&address_space_memory, addr,
> -                                           MEMTXATTRS_UNSPECIFIED, buf, len,
> +                                           attrs, buf, len,
>                                              is_write);
>           return res == MEMTX_OK ? 0 : -1;
>       }
> diff --git a/hw/pci/pcie_host.c b/hw/pci/pcie_host.c
> index 3717e1a0861..29d911c9241 100644
> --- a/hw/pci/pcie_host.c
> +++ b/hw/pci/pcie_host.c
> @@ -22,6 +22,7 @@
>   #include "qemu/osdep.h"
>   #include "hw/pci/pci_device.h"
>   #include "hw/pci/pcie_host.h"
> +#include "qemu/log.h"
>   #include "qemu/module.h"
>   
>   /* a helper function to get a PCIDevice for a given mmconfig address */
> @@ -67,10 +68,26 @@ static uint64_t pcie_mmcfg_data_read(void *opaque,
>       return pci_host_config_read_common(pci_dev, addr, limit, len);
>   }
>   
> +static bool pcie_mmcfg_accepts(void *opaque, hwaddr addr,
> +                                     unsigned size, bool is_write,
> +                                     MemTxAttrs attrs)
> +{
> +    bool ok = attrs.is_cpu || attrs.debug;
> +
> +    if (!ok) {
> +        qemu_log_mask(LOG_GUEST_ERROR,
> +                      "pcie_mmcfg: DMA access to ECAM "
> +                      "(offset 0x%"HWADDR_PRIx", size %u, is_write %d) rejected\n",
> +                      addr, size, is_write);
> +    }
> +    return ok;
> +}
> +
>   static const MemoryRegionOps pcie_mmcfg_ops = {
>       .read = pcie_mmcfg_data_read,
>       .write = pcie_mmcfg_data_write,
>       .endianness = DEVICE_LITTLE_ENDIAN,
> +    .valid.accepts = pcie_mmcfg_accepts,

This is the "pcie: block DMA access to ECAM" $subject, but this
patch allows more.

>   };
>   
>   static void pcie_host_init(Object *obj)
> diff --git a/system/qtest.c b/system/qtest.c
> index 5ff3f9f27d8..e3b203717b3 100644
> --- a/system/qtest.c
> +++ b/system/qtest.c
> @@ -537,22 +537,22 @@ static void qtest_process_command(CharFrontend *chr, gchar **words)
>   
>           if (words[0][5] == 'b') {
>               uint8_t data = value;
> -            address_space_write(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,
> +            address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU,
>                                   &data, 1);
>           } else if (words[0][5] == 'w') {
>               uint16_t data = value;
>               tswap16s(&data);
> -            address_space_write(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,
> +            address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU,
>                                   &data, 2);
>           } else if (words[0][5] == 'l') {
>               uint32_t data = value;
>               tswap32s(&data);
> -            address_space_write(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,
> +            address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU,
>                                   &data, 4);
>           } else if (words[0][5] == 'q') {
>               uint64_t data = value;
>               tswap64s(&data);
> -            address_space_write(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,
> +            address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU,
>                                   &data, 8);
>           }
>           qtest_send(chr, "OK\n");
> @@ -570,21 +570,21 @@ static void qtest_process_command(CharFrontend *chr, gchar **words)
>   
>           if (words[0][4] == 'b') {
>               uint8_t data;
> -            address_space_read(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,
> +            address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU,
>                                  &data, 1);
>               value = data;
>           } else if (words[0][4] == 'w') {
>               uint16_t data;
> -            address_space_read(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,
> +            address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU,
>                                  &data, 2);
>               value = tswap16(data);
>           } else if (words[0][4] == 'l') {
>               uint32_t data;
> -            address_space_read(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,
> +            address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU,
>                                  &data, 4);
>               value = tswap32(data);
>           } else if (words[0][4] == 'q') {
> -            address_space_read(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,
> +            address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU,
>                                  &value, 8);
>               tswap64s(&value);
>           }
> @@ -604,7 +604,7 @@ static void qtest_process_command(CharFrontend *chr, gchar **words)
>           g_assert(len);
>   
>           data = g_malloc(len);
> -        address_space_read(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED, data,
> +        address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU, data,
>                              len);
>   
>           enc = qemu_hexdump_line(NULL, data, len, 0, 0);
> @@ -625,7 +625,7 @@ static void qtest_process_command(CharFrontend *chr, gchar **words)
>           g_assert(ret == 0);
>   
>           data = g_malloc(len);
> -        address_space_read(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED, data,
> +        address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU, data,
>                              len);
>           b64_data = g_base64_encode(data, len);
>           qtest_sendf(chr, "OK %s\n", b64_data);
> @@ -659,7 +659,7 @@ static void qtest_process_command(CharFrontend *chr, gchar **words)
>                   data[i] = 0;
>               }
>           }
> -        address_space_write(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED, data,
> +        address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU, data,
>                               len);
>           g_free(data);
>   
> @@ -681,7 +681,7 @@ static void qtest_process_command(CharFrontend *chr, gchar **words)
>           if (len) {
>               data = g_malloc(len);
>               memset(data, pattern, len);
> -            address_space_write(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED,
> +            address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU,
>                                   data, len);
>               g_free(data);
>           }
> @@ -714,7 +714,7 @@ static void qtest_process_command(CharFrontend *chr, gchar **words)
>               out_len = MIN(out_len, len);
>           }
>   
> -        address_space_write(first_cpu->as, addr, MEMTXATTRS_UNSPECIFIED, data,
> +        address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU, data,
>                               out_len);
>   
>           qtest_send(chr, "OK\n");

Restricting QTest doesn't seem right, it was never documented
as "do the access on behalf of a vCPU", in particular we use
that to test DMA path to devices with the 'null machine'.

Overall I feel we are rushing on design change.

Is that CVE-2026-144214 critical? The GitLab issues are restricted.
If so we might decide to delay the release by few weeks and
actively work on a design.

Regards,

Phil.
