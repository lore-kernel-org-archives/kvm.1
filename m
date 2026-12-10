Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796918003;
	b=JcIpk2N6dTOuwH3WqXVFMllXKKaVFI8IkL+EnA8YkEl+tii8LggXWYs93wN8WDtwO+zx
	 hu8nHZmInJVp5LlbqlT0NTHiEAuavHtfMuIFk4kFQJYLZkFax7th8fSLBL5gZVC0HmJot
	 s55wj/IwB439+5b5d0uHyyMhe9uwvomsk6hMu49SKLKHtR30VadIBZ1EoKaTDV/OVVl+7
	 /CDEJViFaLW6KnfluG0zgy/IQYbZ540YVb0+osqxqmmmh1oUvy9GVMXHYHE+A6xy9OUOP
	 +f+dpTnaA4WuPRl/N06tmCn88mgWcuckqr8UiAcTccO7KfOGL/EpSeG1PcHmPwQ8odw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YErFJXmIu2B6zitlTu5fyPPaktBmaTvo4RdzandZlos=;
	b=wQKYqz73d5XL4y1HqK0RvAT96T4LpsAEFTytN9ec/YwqlWqz88y+iq1bDf+MLv8OBYEc
	 ef2j4jYZ0fs8RzKUdLxwljn3H0XcRWcc7H60HbjPo8cPbcX4bBWZZtyxhs2f+Z8o4Zwtw
	 Qh6R+LMedVkjkTb8gt1iTKhqvZnZ9wnOFjlck+tRjHv3Sy+kbmRb2J7m/B5/GXRSm94xe
	 GyPBqiu6Zk3tejAldnClAgLGD/Qg1nvcGI1laWCNtPG6/oUCm36h0jR8zKBuvo/IGhm2i
	 P49UPUCPcaeFU5IQgwThX7ENCu35l6fgLLzH+AGlsoMBhgilS3IsMAOrOEcQwH288kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S1Px0cLx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8515D606A31A
	for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 15:53:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8515D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S1Px0cLx
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-92123971d1bso20423216d6.1
        for <kvm@vger.kernel.org>; Thu, 10 Dec 2026 07:53:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796918002; cv=none;
        d=google.com; s=arc-20260327;
        b=d+ISu+YHKE9ByaXihII/M7ftZj0TqOJcOwqj1TMFc9Fzl3n2rsKyU+msPTho2QMLUH
         Kmok9loafmEvE5pkgXbiy6V0ggYUaRHEhQ+0/nLyDIxmFuKd2NGUBMfY58BXkP93Bl0c
         kPOa4mSD/UxxLBstDihyhSxam8JHFe5IIOFC0qSU/j8SmA26LJ9q8SG6zJQ12bbnOQsE
         lM5/qixhMLsoqMwzPP5OkzCuKW2wWMMtMNQZi1znDCme+7zmh766gOa7CUXCH/FnR+WC
         fxgg9ED8+IT/0+s/TW2aszXBQwbSXzoC4OYvUE6y7B32mQfYIIH6ZZy5yaK0xPCnJopR
         +etw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=YErFJXmIu2B6zitlTu5fyPPaktBmaTvo4RdzandZlos=;
        fh=QmS2JDqUtwIFn8IOOaX8VX70/3rvBzoXgrXfLdLfVMw=;
        b=dIZrXAw433iucyo/jL6cFHnEGJyMGoj0G926gu99/fr8imue4HlKznmK863z2HIF4M
         9zjL747dAF69YWUMfy93EtA4ofixPAdTtLz1K4+E7MGUHrW7o/fD9dRY5T74kuMWllp/
         i+zoXK2rrvEzWzF6ooYKnHkeDvto1P6MYkDlP+x/QFWtBYTsWf5KFdZNwUjvkVQSygnw
         3WxFBz7k+Id9Zyq9CFugppkR1rGqit5Ev4nkzSZ8liaR0bBcvot3hnlw4VoL9aEjpwXE
         Ot8kGR6kWP0N15C+GR6509HWC/FX7mZnlcx4GxE38ljbi2DICta98E336DULYyz1Anev
         L16Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796918002; x=1797522802; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YErFJXmIu2B6zitlTu5fyPPaktBmaTvo4RdzandZlos=;
        b=S1Px0cLxnOtFEONiV4oRBIKPRK3yS810GNyuL/53Rvw14FhhBEXV9u39jNv8YvUPER
         MiXNxplvMbkoCEWMGbK0l9bXrOSd/vwNLiGdIm7lvUsn6KOCaDAgcYOXsaPY0sCaFpMT
         MFBrKkKwi1r+uA6ChjAlidtzjX75+LHFcL50kEAM/RoYVS1hPBwerAPXDUQ+VkvzJSwY
         kby33iGIhOSn4OcNUT3pkoaf4f9uKhF3uzgjws2ulzcggiIsr3BNx/CkslNTijrHx2bw
         X5aJA32UGq/W3AGyPuSGozWgDVJBfEnAt3nmLWId0ZsGHzE8+h41J3IGxIpKGQWeK0n9
         xMgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918002; x=1797522802;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YErFJXmIu2B6zitlTu5fyPPaktBmaTvo4RdzandZlos=;
        b=2peigkuUdgCrQ93ucIFNyMTW5aSa8gE7ZnyqOz6iDmJlmdmfxCVDceJO5Ypr3lpVDj
         b1CvDxUMJKDnKINdhOfpvjn0I2v7uLJu4ssgOG6/n9foU6Lr4z+605LbaT+LpJeY6aJG
         CDCJMSHoW9AvwPRzqMPdxiT9erqmJ0qGZIyHkC8ghFpygW9SIpFCGxzsTvHKZNDP85uP
         76GCRASE6HKQmzgh/mqGOhZ8zHh+p4hWSORsP7ncI+RP8a9N2ggcsTL2DLsLRkmQ3LCS
         ayrduqz1TJaZTeszn0gOdZ/9Z1hCP90f3JC9RgPMrOG0JlsI2kiR6r1BImp27polJDA0
         KeHg==
X-Forwarded-Encrypted: i=1; AL+hErHgFzUBM2cbqOdUbP51ra3NArWNP6Yh38jb4rlNKs37OQDhe4z+mqqjaHaGnb5tE9qWtjs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPEMugXgMptIu1VdMhX7uh2Km8cGmFnzUxMyp9G+i62R5IsO11
	wUoLHdqS8lJ+oUVVrNcDOmPTmtaJDPYFWmZMiaWL2s/WimPtBjgU2NpTRNtPypYh8YjdlkM3H8o
	wCYeTd1ODqimd/N7lF0+xQ25KuoVX12wksDrDTdZj
X-Gm-Gg: AZFdTZfEJQ/2VU/P9kXIyHYhm4WtuyqXWjiyEXFZnyXUrcheSklkCU7kLIqu1nUa0iU
	ENeM0xHNkrc9NZljJtoXKZ+Ndg6M1JtdTegciAsD3f2JToJlxTqzklkYBk+PmCOP9BXPdPXx8sW
	U61qSlopLXszp1EwkdD64xJ6UG4qKM/HzPbwurfpH4yY4lfTg3aCkpLNb/1l9eGke3HK6gLjimg
	9FAJKbnH6t0kL7AgD8btWteYIbfJ35a9BgcxwCWscPWVNK7e53/K+Vf8n+IO9MXdSqN6wxVz6hN
	684FjkYWJ4oNNvqQKHofbzSUaEO2rWbyjnDFqXfHfWpPcxmUnKqBN7VwApTCkXL7oJC7lYV5uhe
	SG5Fpv2H4D+dnRRZ29iHn8YMk14KuP/PHUfFL7d0V8XK/3P1dh4uroVFvJiPEQ65ZoUMJF1BZR8
	ZTaNP7qbcPpjYPMitVPJBfqEn/JXUhglFT
X-Received: by 2002:a05:6214:529b:b0:921:6ddf:1019 with SMTP id
 6a1803df08f44-923c36dcfe8mr96722546d6.49.1796918001660; Thu, 10 Dec 2026
 07:53:21 -0800 (PST)
Received: from 176938342045 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 10 Dec 2026 07:53:20 -0800
From: Ackerley Tng <ackerleytng@google.com>
In-Reply-To: <axqapSNoyubyvs9J@qcom.na.qualcomm.com>
References: <CAEvNRgHb0iGkL+AYEfmdSc6BmUND0M0DTwUjNPxQFnu07SWZEg@mail.gmail.com>
 <axqapSNoyubyvs9J@qcom.na.qualcomm.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 07:53:20 -0800
X-Gm-Features: Aa3M54o5nLdH9YxzfWHw9PezT9C41_PaoqpZYQ83jWJ-V-JK10A_vDPztB75o8w
Message-ID: <CAEvNRgHb7SNOHGA4SONGma6P0ib2WL2ak6A6CW6rJkAfkGGhww@mail.gmail.com>
Subject: Re: [Invitation] bi-weekly guest_memfd upstream call on 2026-12-10
 (2h earlier!)
To: Karim Manaouil <karim.manaouil@oss.qualcomm.com>
Cc: linux-coco@lists.linux.dev, linux-mm@kvack.org, kvm@vger.kernel.org, 
	pavan.kondeti@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"

Karim Manaouil <karim.manaouil@oss.qualcomm.com> writes:

> On Wed, Dec 09, 2026 at 07:02:15AM -0800, Ackerley Tng wrote:
>> Hi,
>>
>> Our next guest_memfd upstream call is scheduled for tomorrow, Thursday,
>> 2026-12-10.
>>
>> Please note that tomorrow's call will be *2 hours earlier* than the
>> usual slot:
>>
>>  - 6:00 - 7:00 AM PST (Portland, GMT-08:00)
>>  - 3:00 - 4:00 PM CET (Munich, GMT+01:00)
>>  - 10:00 - 11:00 PM CST (China, GMT+08:00)
>>
>> On our agenda:
>>
>>  - Plan for TDX huge pages (Yan Zhao from Intel)
>>
>> We'll be using the following Google Meet:
>> https://meet.google.com/wxp-wtju-jzw
>>
>> The meeting notes can be found at [1], where we also link recordings and
>> collect current guest_memfd upstream proposals. If you want a Google
>> calendar invitation that also covers all future meetings, just write me
>> or David a mail.
>>
>> To put something to discuss onto the agenda, reply to this mail or add
>> them to the "Topics/questions for next meeting(s)" section in the
>> meeting notes as a comment.
>
> Hello Ackerley,
>
> We are interested in resuming the Gunyah upstreaming efforts [1,2,3,4].
> In particular, how can Gunyah become a consumer of guest_memfd. Me and
> potentially Pavan (CC'd) will be in the meeting today to discuss the way
> forward.
>

Great to know that there's more interest in guest_memfd! Here's the
alternative providers RFC [5]. Lots of ideas popped up for me though
none really concrete. :)

guest_memfd assumes responsibility for keeping memory around for the
stage 2 page tables, via KVM (and perhaps the IOMMU page tables, via
iommufd, if things work out the way I'm thinking it would after
alternative providers), and now maybe also stage 2 page tables, via
Gunyah?

With that responsibility it's almost like guest_memfd's inode refcount
is the refcount for all of memory managed by gmem now, and everyone
using gmem memory needs to inform gmem for gmem to coordinate that
usage.

With this lifetime responsibility, gmem uses the KVM MMU invalidation
protocol and is quite tightly bound with KVM there.

Also, now every guest_memfd is bound to a single KVM from creation
time. That is also a point of friction when we want to hand gmem memory
over to another struct KVM. [6] describes the use cases and the design
for that. For now, guest_memfd not only tracks that memory's
shared/private state, it also tracks that the memory BELONGS to that 1
VM. If Gunyah is going to use gmem too, would Gunyah want this same
per-Gunyah VM memory?

Does Gunyah only want the part(s) of gmem that blocks private memory
from being mapped in the host/IOMMU (WIP)/direct map (WIP)?

Maybe the core of gmem is perhaps not about "guest"-ness but the private
memory gatekeeping? I was also wondering if there are other kernel
usages for not memory, but a reference to memory (alternative/any
providers) that userspace has a handle on (fd) no access to.

Question for the KVM side: somewhere on the guest_memfd wishlist we
wanted to be able to have special, virtualization-specific mapping
handling. As an example, if the last page of a 1G page had a hardware
memory failure, we want to split the 1G mapping in stage 2 and only zap
the last page so that the guest using the first (1G - 1) page would keep
running fine. How much of this wishlist should be shared with Gunyah vs
kept KVM specific?

> [1] https://lore.kernel.org/all/20240222-gunyah-v17-0-1e9da6763d38@quicinc.com/
> [2] https://lore.kernel.org/all/20240829-guest-memfd-lib-v2-0-b9afc1ff3656@quicinc.com/
> [3] https://lore.kernel.org/all/20240618-exclusive-gup-v1-0-30472a19c5d1@quicinc.com/
> [4] https://lore.kernel.org/all/20250424141341.841734-1-karim.manaouil@linaro.org/

[5] https://lore.kernel.org/all/20261106-gmem-alternative-providers-v3-61-8484dde66a7e@google.com/t/
[6] https://lore.kernel.org/all/20261026064424.3003536-1-gongtao@google.com/

>
> Thanks
> Karim
