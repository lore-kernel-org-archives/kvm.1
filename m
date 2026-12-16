Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797390268;
	b=qZY0drFp/V9VAsMm/uK+gq8RAKAyvjyXkxR50JbBX61UnpmS+PLcBkCPP7QAc3ZhN3OK
	 pH3My07NBdyVxEqad7FNpabtdP4ZuK2vo3ypfl/mzcRRk/624ukmq3WeVImOu1i7dx83g
	 AG2PBkgj5uYzZIm1Whtp1b2nOz5abYj+jiU8dllLLgYgeNC7VojJY7dLBzjrNFkWZHoS0
	 wokVVLamg7tDMq0yyocf3GB2Lco24F9UPMbSD/6SnQfq9n/ABIgRCuVfuESx2EGjLms9B
	 W5mY8+6DysCdOAOd9RGxUInxf4kfV8FIMczd5ZRnVH+2mKA6zRIU+0X3jd0gxYW8LlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797390268;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=TzpzT5I0jJdHNPpj0LD7NV3BsvyOMola8dKblCQgoEY=;
	b=Lfr2TtbxH/Mi9AWwhHxUiDtPTWGtmlucfZNyPHsBFGDb/sCMQ5WMTaek+4y9V6msGxcf
	 yp6l0xMjDBKM/Qe5TpXTVPP5lmDAKj9RUncNIasAC1Tyh/FpfaHy1hFFM3ruE0nwdj19m
	 59mKxutyWKyasfchpvJmNPAxBEN3veBakdVD2KITikcQN+xvf+8Myrws4hIJyUCLVzIaR
	 E2iY+oPYS+FGQwC9KwFWDN5sDV655dAbNgfITto1Nffp0ZG6FipOIiukJuF7xOZ/vY9fw
	 gyKfSdS5s+ppHMHnsB7sl5pJhp05fNFXM9WtNbMGO6z+5DzyEhePacNvP0f5eiFkVmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MQC8Nma6;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GdsfKalj;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4465F606A31D
	for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 03:04:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4465F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MQC8Nma6;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=GdsfKalj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797390267;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TzpzT5I0jJdHNPpj0LD7NV3BsvyOMola8dKblCQgoEY=;
	b=MQC8Nma6igaYLdYX1WS5nF9SaI56YfFirk+yG132Ga9n5auN4hBKzcslSjzEV2u1dgu3xy
	ilS/OK/hjqYv3blziTZT4TQHhxduucoljAcBHoJKGSM/2RmfCZpOaqHE3OheVyzQUrfdYI
	Si35UrTBRWq4ek3FfC04ulyhaKPKn5E=
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-323-hgYdhiRSPdiEjI8bJFdjFQ-1; Wed, 16 Dec 2026 03:04:25 +0000
X-MC-Unique: hgYdhiRSPdiEjI8bJFdjFQ-1
X-Mimecast-MFC-AGG-ID: hgYdhiRSPdiEjI8bJFdjFQ_1797390264
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so1850178a91.2
        for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 19:04:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797390264; x=1797995064; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TzpzT5I0jJdHNPpj0LD7NV3BsvyOMola8dKblCQgoEY=;
        b=GdsfKaljOro6/KRdLCosvKv8DBetScqtC/gTYS3RP9O2C4IrW+K6MFBpJW27FX2X+a
         FgsZzlopQ9nEWO5YkTcUeM1KZML4QdDY8/meq8Yden/vpTiaHOVnVYzeVFULeTgX5EUo
         aA4m1hbZc3cgaMSm7znRcQsKKWf4c1laI3ANJD8c/QEo04SKKOqXSOiqQ9ZaQSKzdxwR
         pplGmY8tyyTjuanbEs/jpYYjQUMzQeNQEOXLmHXXn03KF96q2a6W+zJZlvwSkfHy2jfz
         BeiALq2ro23/eBv9uenhTpaLpHyEFn+UrE57iwXEXmnEvzRuKX96Mp1lZT0reL0uw9I6
         Tn8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797390264; x=1797995064;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TzpzT5I0jJdHNPpj0LD7NV3BsvyOMola8dKblCQgoEY=;
        b=0zixAxmQFlhyPKCGrSnrJAv+nqL/qiXiij+Hw4u7xiOCP0sB6A18UBC4TK01koire2
         zt/zY2h5VlweZHlME4/m29TSQQoTREgoM+u49L7ErlDOYx6jPKh7uk9Fk4LRiNyp60Ac
         3f1AyHIijq0lHSAEgFinANBLiPfOftCvFaNSOqrMRCg8K5SpFH/TIJqNhNQ6D00rzWYH
         hHqttwkfMCgsLZ/DD/svAQDXpiVv3WHnT4nnHgeHLZ8/V8W/N/Gwbu1nAbajcdVbAxSz
         Zl5cvj71OXGGXPc9rW8Vy9/BSmOZtQveKHZ6YPrE0C7OVQKpzpu4yAoYUSy5Qhqdw9H8
         vjwA==
X-Forwarded-Encrypted: i=1; AL+hErGR9rtNvEX8v7YK+5qZ+4SmUqtddXo4N2N3GTZVKzNeFVgVGziDznCZL/S4orMBLg7C+1w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHi4IeASzbUnGVxLQ0A/HQXjPzxmg/DcITzycBl1U8DJh+YYc+m
	36bZOk0B8+jj02SLCONrwRFC+Z26e7BCnRy6q+Mln7ms1T7qQzV2fDtCeDokmsipKqr0zQp5O53
	3hI7YFJcGLnHSQQClhBI/x9wOj4Jk/ymHP0iGGDq/PZ3OGdfREkknjw==
X-Gm-Gg: AZFdTZc6HIetTkjgKtn9yqxEQ1jAuzr0myMBEO24haBEACtGC+JGKsJNQUPQj3ofeQe
	wNxd5zJgstsQGuvjfJ9O9EpYyxhkMCDm0gtCgV1lItnePUc3VAsG5f7/3x62WsHMuBcRlCvaZFI
	v7upZR6RBySL9ba9M6eGlPoMepUXJumrBX/iuEsuYkfPgJC4aBQGGPQOalGt+bwX3voQDytTNFO
	6dxgsBe9dAW7lHjuK6uLoqDyDRzDUSo1haPXkwJf/snu7LQvzssLPMZDytaH3zYshPKzSgNWKvV
	qnQ1BGzm++ZFiIFpNADaxKX/D5/W5YU4JCqQD43j13bNwHQFJXOt1lRrhZL7Ry6MkR4k8uaF2Fv
	7cqnB3r3xF9ympmnHzduwm7xQLpz8Mw67yYWYDriyZejCPK0f7bjFzN7zGqmkzZhtp2LsjIWbkN
	WoRlQVHNLblo6HBeG/Yu9zhc73l7yoOptDGInP
X-Received: by 2002:a17:90b:2544:b0:3b3:b417:607d with SMTP id 98e67ed59e1d1-3b94602e684mr1376951a91.18.1797390263782;
        Tue, 15 Dec 2026 19:04:23 -0800 (PST)
X-Received: by 2002:a17:90b:2544:b0:3b3:b417:607d with SMTP id 98e67ed59e1d1-3b94602e684mr1376917a91.18.1797390263256;
        Tue, 15 Dec 2026 19:04:23 -0800 (PST)
Received: from smtpclient.apple ([106.219.132.68])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm7132926a91.6.2026.12.15.19.04.20
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 15 Dec 2026 19:04:22 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.4\))
Subject: Re: [PATCH v2] i386/sev: Fix AP launch measurement across
 confidential reset
From: Ani Sinha <anisinha@redhat.com>
In-Reply-To: <ayES3IJ9X3nnXGtn@nucbdw.ghoffman.csb.home.kraxel.org>
Date: Wed, 16 Dec 2026 08:34:07 +0530
Cc: Michael Roth <michael.roth@amd.com>,
 qemu-devel <qemu-devel@nongnu.org>,
 qemu-stable@nongnu.org,
 Paolo Bonzini <pbonzini@redhat.com>,
 Marcelo Tosatti <mtosatti@redhat.com>,
 Zhao Liu <zhao1.liu@intel.com>,
 kvm@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <073874D7-AD20-4F9B-A685-AD35F041C087@redhat.com>
References: <20261208184129.24960-2-michael.roth@amd.com>
 <18FD7FAC-AC26-4118-AA2E-AE32B7DA96CA@redhat.com>
 <3s5i27z5pr2loimoesm4lsujb3wpcezl263gb64lcilg7zey4q@4vlaze3qrqqf>
 <73E70792-63F3-494D-A41C-F7F453DB92D6@redhat.com>
 <a374aurlqqfuek575f2xdymkqlokdknazef3inl4gdo5qb4w3z@vkhnqaw2biyq>
 <b6bc16ba-efff-354f-544b-3b5df9cbc0a3@redhat.com>
 <ayES3IJ9X3nnXGtn@nucbdw.ghoffman.csb.home.kraxel.org>
To: Gerd Hoffmann <kraxel@redhat.com>
X-Mailer: Apple Mail (2.3864.700.51.1.4)



> On 15 Dec 2026, at 3:47=E2=80=AFPM, Gerd Hoffmann <kraxel@redhat.com> =
wrote:
>=20
>  Hi,
>=20
>> I have tested the above for TDX. It does not break guest init or =
reset.
>> I have also asked Gerd to test this for his test case with IGVM and =
check
>> if it still fixed the issue he reported to me. I think we will.
>=20
> Yes, it does.
>=20
> Tested-by: Gerd Hoffmann <kraxel@redhat.com>
>=20
>> We should test that for TDX both with IGVM and without, the above =
patch
>> would fix everything and we can drop the patch I sent earlier. If it =
does,
>> it should simplify everything.
>=20
> TDX does not allow to set the initial CPU state, so it should be
> completely unaffected by all this.

Makes sense and looking at the code, it also agrees with this.=
