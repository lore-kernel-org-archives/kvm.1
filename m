Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797987821;
	b=SF18BrzLO/tKjjmM+LLkISpMn/AV+6d7SUsqzxZ88D47brv4RHDOaAnDRCUHNRTNwxbB
	 ielDy66p6b6JXD/FGhH2qnkF/NFBwdWXTLHzb8Z2vDA9PGYSwHdXDZs5TL7Mxc+OEThTG
	 0WMu4WT2q76yQ786Xjdaro/MPOotIQkPBrxLP9wTKFXeB6myJc536Vs5uMFIdQHHbpU2A
	 WjquiUnzh9KBOc9gTTaxD3dEb+Qc/kvJDdeJO92ZGJYYKX7wkHfsHhbbzd3yUkOZm9thK
	 FSI7swnRqGenSKe8yfS7ka/i6X+yEgi1xyDBU4qo6ZJyo3FRmQLhjEidrXiELH+EJlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qL/xE5YnOZ9GYrB6C++Oa4VcpSj2fqXSbBclHKWj3Po=;
	b=apRLkPLfJ3SKhhvZByuKsYc+8Pt1deVBbhpgay9GW+RY37uc9WtuiV9EezKgG0wXN3sl
	 p7pepTs7WKoDf/E7R8mn+OUVcersTGyF2AfpGLIbkC0cYQnEls6QHhBUol+m9hwkM6iVD
	 8zwJN2BH9Y/K4QPBPUEwvnNjgv5Mlk3oWLTFprB746fl89eiVBcvoBuZYn0CBRhVfPog2
	 0G16bCu9UgaZUkb/jkYkRm5dTao73njpdP2xUIU1Uay/5uH4vVAM7DKUaltiL+sFW6Xej
	 VxPZgjSV5px3TRuOlGUOqjWbVtv0fs9jEtZaz+1kTv2sJkycuA/Y5/tDMu/G9ncWODw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=voO27zwS;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB4A606A31A
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 01:03:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB4A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=voO27zwS
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38ab58f2d41so3123988eec.0
        for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 17:03:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797987820; x=1798592620; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qL/xE5YnOZ9GYrB6C++Oa4VcpSj2fqXSbBclHKWj3Po=;
        b=voO27zwSCVvXhkBPg2pZi3uJJ+U5jBU7hcUaUrW+jqmyqHTB5cpOwFTj6QBd4ZvBfl
         g/6GW2MpzD1UA1qmHciWV/kRFTbmf8doO6PuoZCzEHFhPML5+JT0aTR54j5Ebx82N24t
         4GFc571YMTyp6heeNY9QlfqAt9VbLjsZ9YfB7kSzuFKXOltHHSNFenQnn09NsQUhv4QQ
         Yw6Mi5ISCso+i/qxtZYjHvEvhTQrojCHbB5Vtb++nXTFpk29H4nLs01X5fumpcu0qkR0
         5zkRgpV98Xv4wxL8qNRISX9BBr4wpPRW4K+VncPZyJPe1rOoDYUmtHnSaaAioIEAImq7
         1J7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797987820; x=1798592620;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qL/xE5YnOZ9GYrB6C++Oa4VcpSj2fqXSbBclHKWj3Po=;
        b=dwKo385nTsLyzZNDuaEXIAvjqIYxdIqV5nNEM/5R297EWnJ2sAiRue8rmj0uDhtrak
         6P6eEw3mqBndAVcj1gqXGCLQlGKpWS6uohppLqkklHekgv0Wm6iBjz2cC6LMA+Vaoq+l
         tNyDdiWTX2fEX+co7IucQJM2aSN3m6v8i0YjUTukIUuPcNaP8zuX5RJ9tdUP/ZilwcgZ
         TgIWS437EKc5HwWEJQpHxcUCcfYaEEveUUEBjF09UOR6MRtMbxCwQcQ4d997eoKNBsZT
         IYT1FTNdVZfPE/A8CdaXm531hR3W1DSjgZEslY2s7snxogMZrOJSFSF/N3FEHBiSCaG3
         mNnQ==
X-Forwarded-Encrypted: i=1; AL+hErE8m2LYhAL++FNlU/3mKVGmM+DlIFEZTxuR5xzFsYONun1IRIPEhVoef7yrbx8o1x0kIVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwhrKPJsY+oo7dEqAa7mB1S/LdYennvfvCP3x+ljR64GyEdauL
	dPioj1Lz9O1v12f+CuqBGO0rG87QHjSZyc4i6PwHg17YaTGyMNQUoidI
X-Gm-Gg: AZFdTZc9OOF6OCmMEpB2D79VPOGYb+T6i0bbZnmm4z/0wnGcIgu0LJwdW8W7SspDvXv
	Idd3isNQ2Xt4FuNFG7ys9nhi5TJ4dlX0cvzJu6sheCSwx8ftw4YFSkcSZwSIAXjVofCKQ43z4Ta
	arFFrXFOZE502mZL6CcVHer8DJNQaep51EOa3vfOlIUTzO7YAIt35fk5CYc8fM56jRcvv+/sD5E
	cqOgaYZIr5qVSWqOU5TKy03cM3vD9L2b+B0EJtcZ1qyzLawOZxtKv+53vpebaafOaR3553gGiu7
	vgxqeahUC0/SOxMOFZYjznsxg8qf2MLCcsXTyCDI4ylcHbX1m5an5h0oF4Kwgogu30XHZyURuHh
	pM+Qh+AQ9pwkVX3B6NtGP7EWEfXvMaP3/t4A+2ZHJnun/aP8nxJdCgSn6YeKAOA/pos9tUT8m3n
	YwAlXhRv+fAu1AlPmNSicGr8kRXxuBbSuFSQYZg/ygKnFa/HPd8ukcF0zvEMbgRAREJ0TVOD1ng
	AsnF1/yMnBLX0JSXaRaMnadZQCF01lqRsq7ZKgqjGh50+zf7KETNfdw/inCJAifHjzsMa0oCYbS
	92MZrymvxFhn2s4EvdSZFAOy05e5E+mv0rk75qSkAkShNqHQznMvucRLh29Oty3bfoGwDUlyiId
	Kz1710HsVJhQm57RvpmHCqY9b
X-Received: by 2002:a05:7301:3f16:b0:387:cb1:2214 with SMTP id 5a478bee46e88-38b2790d954mr4979333eec.22.1797987820121;
        Tue, 22 Dec 2026 17:03:40 -0800 (PST)
Received: from [192.168.10.126] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm37058729eec.17.2026.12.22.17.03.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 17:03:39 -0800 (PST)
Message-ID: <9936c351-53f6-4b1a-a5e3-f4264c70a005@gmail.com>
Date: Tue, 22 Dec 2026 17:03:38 -0800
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
From: Florian Fainelli <f.fainelli@gmail.com>
Subject: Re: [PATCH 00/21] MIPS: add PREEMPT_RT support
To: =?UTF-8?Q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>,
 Paul Burton <paulburton@kernel.org>, James Hogan <jhogan@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, James Clark
 <james.clark@linaro.org>, Dengcheng Zhu <dzhu@wavecomp.com>,
 "Maciej W. Rozycki" <macro@orcam.me.uk>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Kevin Cernekee
 <cernekee@gmail.com>, Jonas Gorski <jonas.gorski@gmail.com>,
 John Crispin <john@phrozen.org>, Petr Cvek <petrcvekcz@gmail.com>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Wu Zhangjin <wuzhangjin@gmail.com>,
 David Daney <ddaney@caviumnetworks.com>, Atsushi Nemoto
 <anemo@mba.ocn.ne.jp>, Huacai Chen <chenhuacai@kernel.org>,
 Paolo Bonzini <pbonzini@redhat.com>, Sanjay Lal <sanjayl@kymasys.com>,
 Kevin Brodsky <kevin.brodsky@arm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Qi Zheng <qi.zheng@linux.dev>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, linux-perf-users@vger.kernel.org,
 kvm@vger.kernel.org, Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>,
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, stable+noautosel@kernel.org
References: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261218-rt-mips-preempt-rt-v1-0-860f28dc63e9@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Théo,

On 12/18/26 12:42, Théo Lebrun wrote:
> Hello all,
> 
> Working PREEMPT_RT support has been tested on Mobileye EyeQ5 and EyeQ6H.
> They have clocked a few hours~days each, running part time with runtime
> checks (to detect bugs) and part time without (to measure latency).
> 
> Cyclictest worst latency numbers are good, going from 12ms to 115µs
> worst case on EyeQ5. EyeQ6H goes from 35ms to 190µs. System workload
> was a mix of idle / hackbench / mbw / iperf3 both ways.
> 
>     # cyclictest -m -S -p90 -i200 -h400 -q -D600
> 
> Please note that a good chunk of this series is not strictly required
> for *my usecase*. The goal was to make a read-through arch/mips/ and
> fix glaring issues. Hopefully others can test and report back; I can
> give pointers to anyone unfamiliar if needed.
> 
> Below is a list of patches. A star means it is code I can run on my
> targets. The rest is all theoretical (because platform-specific code).

I gave this series a spin on a MIPS creator CI20 (JZ47xx), Sibyte 
(SB1250), Cobalt Qube2 (RM5250) and MTX-1 (Au1500) and there were a 
number of fixes that had to be done to be able to enable PREEMPT_RT, I 
could submit the platform specific ones. You probably need to take this 
on your patch series since they are not platform specific:

MIPS: cacheinfo: Use the CPU passed to the cacheinfo callbacks
MIPS: mm: Read the CPU number with interrupts off in R4K TLB flushes

https://github.com/ffainelli/linux/tree/mips-preempt-rt-fixes-upstream

Thanks for doing this work!
-- 
Florian
