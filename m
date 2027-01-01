Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798762286;
	b=s2pPQuNtXNnGkgwml8xSRUuS0cbwH5KYiNZYc7r6MrQ2bqCMjWvnJTWq0kmv3Q/QTxO3
	 SbzgdmGDYlx7v0+6/LoCyQO2dQWm1ge51EBkoDnrNpBwU0QoUxl9aqzWUewBxvBozVCH/
	 19xXz40PvEm8dxbGnM554CR4GkS7h098TtvcKaK8TGfAjN7QBjSa25bx9cb9pbrLEnNXZ
	 7JCqTTZHVn12WWXnzIGSii6JaYVH7mjqh88T1jKVwauGABGDWsYW0+4/2F5jinWsSMXCS
	 Dodfa1i3lI0j6EX5VGSS82KvU7YG33iT2n5Onn7UPFR/uNp+vHKPBu9avzpfzVkcVAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/bG2jbK32nGI7qT5ZLqh9Xt226pTmSrn37TD6hWT02A=;
	b=SuVRg6MFolEKwn7NyHZogoygzMCqigWUcHDO+3Z+nLIQGXUT7uUNOffVzraNfAiS8D2B
	 EkEly08JSfG8t6tzxqFi3kdHu0lAGB9uJB3y2QDpa9euaFSLpZ/IpbPGrw2IBQ/DZLdPW
	 W1wnQZZq04r6iX3rJTGAw9/NxM+/geJLTJKHlaR4JBNaDnO7uQu+Ih+LSNjF2TTfORd8b
	 TfkCmlC+rLG4WWrKVwcpen+wyu7wbo0ei0PeHZThvy2imwG6c73lP+px8Jrh9iYZtUcw5
	 42yKk3jv76OsLVztImJ524q5zMMMPR+Z55yOC+BRG1nuT/Wh/Tlv0Yxj2+xgfgEkBLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flashbots.net;
	spf=pass smtp.mailfrom=flashbots.net;
	dkim=pass header.d=flashbots.net header.i=@flashbots.net header.a=rsa-sha256 header.s=google header.b="I/N+YhOK";
	arc=fail smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF158606A69A
	for <kvm@vger.kernel.org>; Fri,  1 Jan 2027 00:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF158606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=flashbots.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flashbots.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flashbots.net header.i=@flashbots.net header.a=rsa-sha256 header.s=google header.b=I/N+YhOK
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-4ed6d69bdfaso5233809b6e.3
        for <kvm@vger.kernel.org>; Thu, 31 Dec 2026 16:11:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798762285; cv=none;
        d=google.com; s=arc-20260327;
        b=omm7RnKjQL254Hv9yBZT+W+AJJehmYSG48zgzQgV1W4In5Nc2+xos61UxpWJZ81mk1
         RO1CtlujB9u/NuB7990jDbjuH1faU/5CSXd0YMH9YHyhPVT08blbqGT9sQ7ZOfskdZsm
         KH7s4gnQ6acwHvMkVokezPjbjAZCNfSdM7zvs+Iw5gA+2jVVAkT8nPf9DUkRH7dDCjBr
         EEJKr7ozZJ+ZuwCHWfWanwZXVHXGCKh/WqUEVgJLgfvZ2KrEV2ZG60eGEFmOgonTkDY7
         Szpl5QkV6aGTCQJQQqek6OGt8WDRvNMBh9H/I4fR2jYmQo7JI0yoz5h/XlYwT/H1ZKw7
         uQ2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/bG2jbK32nGI7qT5ZLqh9Xt226pTmSrn37TD6hWT02A=;
        fh=hwvv2nG9yMlEmXc2uh/qmER+px+LaPM5bjncLJmAquU=;
        b=kX0HV2di2PI6zwbxXS8qPVkZQK7w7Xf3DI6hMot1QPnCQG5s83pUlmougf9+xloBcV
         rsuVj6A0Ep5q/7j6hBOl1jTawqDQQrQ6JwKfQl59sgKFO6CCMDyZOdiMOBBDEFVN7li4
         ocisl9Y+5/V7otpFHofmwqZqnCSDvAkQO1VqB1e3ZPYl0WxZ+YI291NvcxpOIqQPA1jp
         AhIB/8cTXGcU6wko6584mc49uty/SIPAQEgYgpO66SEgSC1N4qHohcUwBN0UI0uvI8NM
         eLraYQK8v5Wuh/0HRDCq8YaLdPVFZKXWJAy/uQ6WVTQzHvmoch4XwNmuwAdQP4K5l+rr
         CUZg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flashbots.net; s=google; t=1798762285; x=1799367085; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/bG2jbK32nGI7qT5ZLqh9Xt226pTmSrn37TD6hWT02A=;
        b=I/N+YhOKh6jPyr1UJDIrvuvEIkh4cApaxkQ8L9ipfRK4eGtVAgjLZWlW954rhUQP08
         5v44dEbpTc6l7vL/CLsQZDq9uWVB6fpyqdP6CQGklB9fl/DycOCTdd/cDBkbi59yukz0
         0jpAt5aWt/hfRdocTbE376Af/Xux3XhxCBr5KL8UU21gtStfhY0WTkWnZ1HIY3YHzEP9
         JAwg+2OpvXjAHE6tc//5lmrk/a0do8FiW33ZY9xJUECbFDL8IZSsSjNcz5ox9s5q/Rr3
         Bhrn7C+SOP+BQaHCRPIJztdYkDnAlAKrS108L9lcdQmqafWKZJoFB+vcjVSv+Xyijr4k
         3SQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762285; x=1799367085;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/bG2jbK32nGI7qT5ZLqh9Xt226pTmSrn37TD6hWT02A=;
        b=iKx92MOJ92AqKsBWCk2d9hu/NdSeT8vfQ9JD1hfD1qWKgCZYwuI+VwnPD2zK1UK4O7
         d6URqb9fEvFVajVFAf6MjCXT+3ggl5RI501OlsjnYx21zFv2ZlyA0hpKtCd1jgr7slAh
         BKDz3V31x4TGGR46vc2f+fYnPYPlkKB2dbLlcq6fuzlhKwfSjXXnndUPw80KN0bGF979
         AokjSBacO7pm9jHW5Mo44m8zuEivgNAG7BXywEOaRHxJ2KJmFCa2CiJXh0vZYBlX58Zv
         TBaTR+uah3gyCq29MG/EeNk9dY6cA+2xBZCHf6UhSFzm1OpP5EIXvsjBv+8x0wxX/CAl
         AxUQ==
X-Forwarded-Encrypted: i=1; AL+hErESxdfEi5qQy5ZNR/IRSYQoooDkccu+D8/3jB5kZ7MIT1MPWsdB7bCB7YeKvDItF3pnmg8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKoVOUhFoX7QDAmq05WeksKXnYPSCjLYfAC2tyKxwNzh0cFDke
	skylL/TKwyuuhR/r7YdiXLjNSlzRMoYncBu+vPAE4S07IXT+reSFpgnuQYiSYVSzSgADsjdee4P
	cvfvTuqINB7Fs7MiINFF2Xw/fGBfnm4r2fpJBVqSM/Q==
X-Gm-Gg: AZFdTZea+4TQnBNKuNJvKiMsp8C3w/DpJ3EUFBlYG3qXpwuiRhfPtKWAX8wTbkzt99l
	WlecNJFEm6T45/li2NkhIFfMoTpCbhVMaiMlliJ+VyLOVM0GD0hSBYOQRQ3UMW5/eaFw7LQ5zYS
	bt7pAy7TWO8mOAGM/10KWOIWmS0R24L+9KjOplt//BJfU53DvFJxEUvwwD/N2eez2/l/mXZT6I1
	0gKMDoTXAfwpgT+84K4lLwER1Mjjj1Ohbz8WpqfVBFTmn0Y6mWwNhooQr1YxlV5n81QO0JsucGc
	gl9JfxV0sBQVgN7VKVbpnS9FDD0/h8PhIQfUEi96ds5QITB87YQUCxLINzrjtwydboAdNEv5pt2
	Md6GRHIFbKW8V6pSlr3I2Ln5zsVs3mr35BUYIktP7v4FkZLYZGesM+GES0m9YbYDXa6CMcjyLyq
	mN2Cb8L/nsOQoor3ZGvTrRB5SFiM1qnAOUdaaFJKQMLCnc/Q8M4FG2Dx1Ag2HLjgmB510cscqLv
	sCT4Hg+Q6+AZDjR0TfKtq1n4bzVb0KDccQuiJFV97DfEfvPbkFDpE+vZhuNVwDvi0ora4H2AiXt
X-Received: by 2002:a05:6808:c1a6:b0:598:566e:36bc with SMTP id
 5614622812f47-598566e393fmr5356740b6e.9.1798762284801; Thu, 31 Dec 2026
 16:11:24 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-tdx-guest-quote-poll-v4-0-d89f26854b88@flashbots.net> <ayyZYWl65tBm0lht@intel.com>
In-Reply-To: <ayyZYWl65tBm0lht@intel.com>
From: Moe Mahhouk <moe@flashbots.net>
Date: Fri, 1 Jan 2027 00:11:13 +0000
X-Gm-Features: Aa3M54oaweYH9FqdGZu1XnvAD-vK8rDKPaDHGyPLmuwAQRxkY7y1Gqk_Q1EDwwg
Message-ID: <CAKV3HMO+LCZQCRash+HY9R6c9fKFDRdmjeRr02h79bwPq9LqoQ@mail.gmail.com>
Subject: =?UTF-8?Q?Re=3A_=5B=F0=9F=9A=A8ext=5D_Re=3A_=5BPATCH_v4_0=2F2=5D_virt=3A_tdx=2Dguest=3A_Fi?=
	=?UTF-8?Q?x_and_speed_up_the_wait_for_a_Quote?=
To: Peter Fang <peter.fang@intel.com>
Cc: Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Erdem Aktas <erdemaktas@google.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Dan Williams <djbw@kernel.org>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, 
	Xiaoyao Li <xiaoyao.li@intel.com>, Jun Miao <jun.miao@intel.com>, x86@kernel.org, 
	linux-coco@lists.linux.dev, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 2026-12-23 at 20:02 -0800, Peter Fang wrote:
> This sentence is imprecise, as previously pointed out by Xiaoyao [1].

You are right. I told Xiaoyao I would fix this in v4 and I did not do it
properly. v5 will say:

  The driver checks if a TDX Quote is ready immediately after the
  request, and then once per second. If the Quote is not ready at the
  first check, the request takes at least one second.

> This talks about a different series but does not mention what this
> series does (the fixed 10ms approach). It is only mentioned in the
> changelog. And IMO it'd be great to see a comparison of these two
> series and reasons why this one is preferred.

I will add this comparison to the v5 cover letter:

  Jun Miao's patch [1] fixes the same delay. It polls every 2 ms and
  lowers the timeout from 30 s to 1 s. This series polls every 10 ms
  and keeps the 30 s timeout.

  - Polling every 2 ms returns a fast Quote sooner. Polling every 10 ms
    wakes the guest less often. Rick agreed to 10 ms in the v3
    discussion.
  - With a 1 s timeout, every Quote that takes longer than 1 s fails.
    Rick expects Quote times to change, so this series keeps 30 s.
  - Patch 1 fixes the timeout check separately, so that it can be
    backported to stable.

Thanks for the review.
