Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798291254;
	b=Fhsr/rHTqIGBGiIvJ4AFz9T4JogOHLBf/oVqJ0bQ/GvCUg15uyC/T0FmsidhunmWPtgD
	 vvX7XaJiwieOlURBu04wtRx+ZprLm3fwYESRMRwIeinRUwAnS+uXDH8jeqsSofZVR/RPL
	 d5d88Wl5jpyJQ0S+fV38LSorlYicylBMyM7uhdznmPy1PnJPgAuut07Rh+UddUQaA3+76
	 p4N4Doyg/z1jCqolH3WvuiATs2rH0HCFtU6yFu5S7ZylrnNu4/SffPsRGp55nZ3vhtZGD
	 8amkujJ9N7pq7CMQpr24scublA9PuKA/Leu31CC8GoS5m6o0be0xQJEY2tfN61vM7IA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=6vhY8lkNT7UQaqU7QQ9UuGybFdbqLMA9xdTNwPMJ4sY=;
	b=2urLrSxJUHvwomcNogbA/2dlPZ/VvRQFItJ2SbNa/bgBxLWmOHrdR93ejsHn9VQPKqnc
	 3uJXmQwmyQk3ClIptdRN8iFw8UhvWTVZP1chl4Wn2mBbhBF2XiJNzGSUwS+kcFnfbH1AV
	 V8ZPX0nQATcRT6ZeqXooODL9BRNjVe1jeKlsirwjg04sdRrBVjsdjr5nLo4UI7s+rZkg5
	 8VGumJ417pEdzl3AXm+6DySVNuYWUM3r2m8Ln8O2Qe8NbYbO0lXw/F9G1snGjkeaPeORl
	 NQXAdOmJrFShVPmF0Ld3vb+uQcN9Lm7t6SLkKzhDu4t0C6SIj9l3dHIdcJxBuztI9eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="I5tdbr/i";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B01AD606A31A
	for <kvm@vger.kernel.org>; Sat, 26 Dec 2026 13:20:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B01AD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I5tdbr/i
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3c316e01c88so2630901fa.0
        for <kvm@vger.kernel.org>; Sat, 26 Dec 2026 05:20:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798291252; cv=none;
        d=google.com; s=arc-20260327;
        b=P9msUI+utr01ozcbmlActX9EghfvbYMRTqvS2GqzGiVJ/V+lZi99WyJfKqvsyh/Aut
         x72gp/m+OSABM4NOcVroQae82ioSvs70jPvQL2cwzRFFN1PuC4HLYYKNDZZuNGB2+aGU
         zbljuLa2FVqQDU3D+QNGzns1O0yCXajyh2Qrd9fSbrgcChw2GpUFjcjsV0/2GbnyNHbz
         p7UPvh7MraPSuPE55w6/xkzFYMTgRAdOSCRZ+8a/r3zO7K/3dp/Yn7vcy4/B8HDhMiax
         71PcgYu5ed5oJtaucfdqsz6ZLoanqHowIpFe5aELDndIbS5wKih+y/AQjFgAnIHDXx7V
         1Qlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6vhY8lkNT7UQaqU7QQ9UuGybFdbqLMA9xdTNwPMJ4sY=;
        fh=fItrUtV5UsY1KSNx1ZNnzv3miYMbODbRRQWQ18AP5Zc=;
        b=M7fcIl0Wjj0bjlC2pMwup3tg4tGjRlXmax79SppCZjvgxjH1PhWrHWHciAMIb25E4U
         aBjZJ5QHnMXD7iEPgBKTYf6ms5h/4bYGrfFsKvr0DwODqSAyDzEtJHHv77SxE61Bnsco
         zg3yr98bRJm88WQffLYzojaRtFBlAGlnKU1WrwL4exAr+ZjHbI4uHv6Z9NZSfXVgDkpc
         +9Btm5JWbvFrk001YaaOY+n/CFnqVkjxnUye4vEgDMcZsfTt7YryVpXdLCzwl7lgrnMJ
         c8oMr2qXB81JNc7axBLbtGoVYXIaCJJwNG56rkeI7Ty7+3XMLqOfBmAqQfnrdecsGVw/
         ECdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798291252; x=1798896052; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6vhY8lkNT7UQaqU7QQ9UuGybFdbqLMA9xdTNwPMJ4sY=;
        b=I5tdbr/iRoHcvUpPc05+q1WDDtkuOfc0K/kmuGtWo1pXYjIeZ2TgLbqvl1W02rjqNC
         uoTTvSSJ7y//FXnsqwDpER3IdO4ZkK3Xoq27g8BF9B36z/FydSwcyUf8aJmM4T15YYBa
         P2HZz1pkzyyfScuL02Gu8XrY0IeO4YC6Igyj4Y4NdF3iJWZdKn3m8mKn/ye9zceZ8H2K
         8m0yBvegO/XLdaSO2hWO3gubNdjDqSOJlYgJzsFL+h3cVLh+RrjfBdpbGcCAe6H9n31U
         zj2qfV8fQkVlFIGm5bgcd/HVllV5jBqCRZ3YarkNWzlK4JN96YDpsn1IyVZOlGPdV2kR
         ruYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291252; x=1798896052;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6vhY8lkNT7UQaqU7QQ9UuGybFdbqLMA9xdTNwPMJ4sY=;
        b=YJ+nCusbENy75RaquDF2KXFr2KcTsAeoJjwxt3XMBMCZ3tbF0xoUaTe8EaD07wJ6kK
         6gPQqDZRnXGDRIV/ksXR2w4BkIp4ZjWrUNtdRGj1fn74ZuMJWY04k4n0bP24buK8litH
         7TIZLRUSV/nLplqWTnIxeOIPYF4WpHS1KGKjLUni0kIBL1s1IJ/QVeHO4QpZF1jtJfto
         /CTpp6MWJJPM/PRUC3YUoVa6FeqhmjDq9mqr90XDDy3fMYUs9P88YEUBmTHSfiojAiGv
         pzNHILzvNV3thZ0bp/bAQXLyuLTS1qzNViqGVAInqbFxhBXrePFKTJevkJk7ljWQgn/u
         aCfA==
X-Gm-Message-State: AB4q+uEJK7syEPryLpyOztL7aZXZVyTMNv7lRy0rCU/kQv28a05+AMHE
	quTrcj60zeTasQsBcD6QcyaU9dCuul0qd9ZNYavMYNRyBxQMCNJsaGOnd/3VkA8WmhhkG/KUXJL
	a9zDvKjyS6BhK5zhHn+s19/qFRGK2vxR6C6mX7FU=
X-Gm-Gg: AZFdTZfcG2fnJ/15pmeq8YQCMdonIFblFjbvg0PESDIMNWKAC7suvKlo73RzgRZfYaB
	Rqqf7wpG+gPXvcXyo52aB0Ul30uQGrDlsXeviwDVfOUoHczB2Kp3tsVJmdVDq8B5Elf9WlMDtTM
	4fdxsZLmZLL1ZTN8+Uft/YUhPAxa4Oy5kp/rohXL9D8rhE26YZXIDtQwnS6EExwuU7MtYIRwP/x
	k2JW95TK55WtLcLxip2MQYIAFJ2RwTgT/I/RnT/0O1VGGRGn4Rg7ke78Zeg8EG5PTUB6PM/OXoS
	rzCUYJ6l8OQuI3onMVpGI4bbL4R2AOaPgGkEEC/2cBNG3rfWsmau23hUiKJ3CzgE6MiQ0VSAndU
	nDOY7+OT0I4GxkTiwJwuHdF7bc0EHbPzTE/2KI9p/U0ti9fX+Q4re2AxTSVCAWTbW/Zl3oJ2mDD
	N9iRVTVENJxm6TvThf
X-Received: by 2002:a05:6512:128a:b0:5c3:99e3:900c with SMTP id
 2adb3069b0e04-5c5a3d08687mr3306271e87.3.1798291251428; Sat, 26 Dec 2026
 05:20:51 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226123911.17553-1-ankur.agwl.linux@gmail.com> <sashiko-outbox-288944@kernel.org>
In-Reply-To: <sashiko-outbox-288944@kernel.org>
From: Ankur <ankur.agwl.linux@gmail.com>
Date: Sat, 26 Dec 2026 18:50:40 +0530
X-Gm-Features: Aa3M54q_Ds2rxzV4nWFH5EAv7AtdGxXJOjfQ_1aAwB1M52-q-OTU0tbSHrT9Y_0
Message-ID: <CAGdVvy1cDBbM9dLJRWyn2pR2j-Xm8mGQYyhLY8Y-KitMVbUCgw@mail.gmail.com>
Subject: Re: [PATCH] KVM: selftests: Print effective kvm_max_vcpu_id after fallback
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thanks for catching that! I didn't realize KVM_CAP_MAX_VCPU_ID returns
0 on RISC-V, where logging 0 is intentional. Please drop this patch.
