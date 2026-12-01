Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154324;
	b=s/dVCWuFC8xEH/QVZrLn+askkAkJVDXqCLo9baL6C8xYpU/JiQ8N7edAY6C0Wyfkbb0S
	 YkyLQuEN4/UQImIjb6Xhy0vYocMBelccOdpr2kpkPlvz1Gk+8Lz8RrUcKCULVJDDkscqF
	 KsQVTFkp/rE9qLqf+4Nz926ut0+KM70jC30uxJJSn2NN+4fTAULKbMaUYhofy9SmF0ywB
	 mCjWIhSE+p+44/7+R1LQAwYyOonzQ7DW3leZMuHuib70lZvyFXeVTy0OWfijdevbFoJp7
	 joLZG3XsPJjQMKHXFiOWFbpIURx4Rg5IZ1zsfVs4rW1K+m/0xL7ICXnjL5Mri9U9PAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=I6qAst47BoJ4asK9k4td54oIUCO7oajbq0F8YInNzZI=;
	b=UZS8cv4SM7y6jghUSDsHoDE3ahFp8M4TU9msM19yH8bhx9xeALgJrdfrRpEXgc81JCSo
	 cAw6VBbR9ORX2ihIeRkvqKMQvDkkUUhqpTgyac04UrfL+gZwl7JniCVWXod81Q8CTTEM9
	 Jms0RGsKA8EpSoGAh7DpV+n0qNBlo1rh6io+59kZzy6oxWA7OZiH05i8o3T7XUMHV6z/1
	 fokyPuziN9nAQi8PTcwP9XovDb7QCVN7omb5e7fXqGpw+gVQ4vBA/In4uSjoIQRF056Nj
	 yQ5XbHG/QUhrgfeph008/ryNx7PEXCK3XzmsF2PHkbvDUOmQwaCSbPJaMM9D0wcTDug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fGDF+JGo;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F14B3606A331
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 19:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F14B3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fGDF+JGo
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so15430614a91.2
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 11:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796154323; x=1796759123; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I6qAst47BoJ4asK9k4td54oIUCO7oajbq0F8YInNzZI=;
        b=fGDF+JGomt9xASATuF4HUcCs7qBWQe1nmo5nyrpS8qOHL+AEo/8q3ILVQXsjtJ2Y3t
         Yc38IybdA7yjQQ6wqRaHc2pTma1i3PlyBTnyvulyo9bjNtfZtqZf9bg9YXfSRh6jgm/H
         mRmR+yB8jkFCZBbkcrWzb9z32D7M5iBOPMsyzRbZ4ENp2/U/FNZubOxDycrWm3KX/o5A
         FhKUO1fOP/x9jQSnarM5rY7SItehyi2EewxaXvecyc15RCMiegzweWfBgOyCRwgMpEND
         e1fJlB2r2pEOImn2eiey9sacuml/dga3LkgIU2Yzd9dHoia98iRAD60u6eFw1N3fl+Ko
         8r9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154323; x=1796759123;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I6qAst47BoJ4asK9k4td54oIUCO7oajbq0F8YInNzZI=;
        b=jlOaDSTvWbxyPAZ+LkdoXiFkosYDS3xihr+cHTYeFj+L54p5g7+xUISUk1pmB0c6IO
         J+Nfyz8Oo0yWyp8n+5cRKIZmmgNLrXvakkoZ0Cm3TB2mhzQ5JSQ3eKrPoWaxl6ZeXqdn
         nirljKQfkZIf4ujz6rFAxkGHdgEVoTZv551sDQwJH0v9ZhrG8HY+Wg7RsBdeXj992kaf
         WtkdMl708WRixSPB1qvC1rfhRV0dOm160aXcCtijepxp0tXyPhUaES9JS1ernx/hGuUh
         0H2NeirwVSGb8pIBYuzI6OVD4aGjJFx/6TwcQV5+qYSTDZKidWeRBKZzPDzOgFP4iFDj
         vwZg==
X-Forwarded-Encrypted: i=1; AL+hErEw7EljJIHv3h63VhMxF418diE1nr5vV10mzSUmzXOew8Fd19bLt7PgfvmhQFcRfhKX9RA=@vger.kernel.org
X-Gm-Message-State: APuU4Z86Jia4axhjjGqL5r8ML/nviHo3ckztNSJmm0KGFLAM3ctfcj82
	8VeGklGoVHd9oLgiOm5owG5VR0yVt9qbniBCW15o7qUDTR8Hwt5WHCsCyByC2kt1B6sFsxmbfyk
	oWSWTmg==
X-Received: from pjyf11.prod.google.com ([2002:a17:90a:ec8b:b0:3b4:3d61:7517])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4fd1:b0:3b3:fc1f:a5ba
 with SMTP id 98e67ed59e1d1-3b41cafdc52mr37246225a91.44.1796154322861; Tue, 01
 Dec 2026 11:45:22 -0800 (PST)
Date: Tue, 1 Dec 2026 11:45:22 -0800
In-Reply-To: <20261201012137.12592-1-liuqiangneo@163.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261201012137.12592-1-liuqiangneo@163.com>
Message-ID: <aw8j0lMJ-DktiVZN@seanjc-mac.roam.internal>
Subject: Re: [PATCH] KVM: Fix kvm_range_has_memory_attributes() for a zero mask
From: Sean Christopherson <seanjc@google.com>
To: liuqiangneo@163.com
Cc: pbonzini@redhat.com, liuyun@kylinos.cn, zengchi@kylinos.cn, 
	kvm@vger.kernel.org, Qiang Liu <liuqiang@kylinos.cn>
Content-Type: text/plain; charset="us-ascii"

On Tue, Dec 01, 2026, liuqiangneo@163.com wrote:
> From: Qiang Liu <liuqiang@kylinos.cn>
> 
> When asked whether a range has no attributes (attrs == 0), the loop uses
> xas_next_entry(), which skips holes and may land past the current index.
> Only perform the index check for attrs != 0, where it guards against a
> missing entry.
> 
> No current caller passes a zero mask: both pass ~0.  This is a latent API
> bug;

Nah, invoking kvm_range_has_vm_memory_attributes() with mask=0 would be a KVM
bug.  I don't see any reason to "fix" this.
