Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491459;
	b=oiWTwDwcijZ38DnbPKLRyD9aOxitpg2LzZbSROAFG9P88+v32aJ/l3AUPV1/6iEOqXbL
	 1/skwizFbGSwMCjnwqHEHkk682AGahs6nJgP+gW95pug3qqwuJULF+sDyY3MfCa0ZJm3d
	 hcjHC8i29XU81T15ZRbSMEqkMQ/ICuXG/w12nMen8H61ztuBiUIPEzKw/cDtwlZka3nK2
	 a9Lhv8z24OluHjgel2vsRVE+xEk5csCpRgq825HqymjQn+lXWNi6P6jxLCgfYN998y/NW
	 Kqy0LnwYj85frIUM8x6ycLmo98dVrG+gOi3s1tx8tO+fSSE/a+800me/zWLiCK3mU6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491459;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=LPwnIQxpHRhv4ndJsRx0DsWqeLVoWl+pRLDWuTVnei4=;
	b=W0H5ZR70bPCGS3fmzR/t5SDlqCXWd2RcwHxqbk0+rRX7VUz17uiJuFyMEwDGPottj3YL
	 hV+71U1cuAYEsTciG3XK/hIxW7JCr5FxgJ42iivEgD97ETREkvi7PELRiLuF0diesPLCI
	 6sWP+b8z639o/QlnsnNjaRCBGMRDc2EymClv66IauqJY7wGRWWM/uNeR8gg1itdCu71bs
	 09C4tlOPIpnDdZOUu3/uRskWe2lMxw/p4xDjBn6XZ21qecoA2gDiqEKyLl8Ek/8jm89qP
	 sPVnL4az4kA/Y69nE9YaF4KVWCUtvcD1VY5N7+espYJLSZ/CYZ9JPP1XZ+pxSnB5hfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KTe6Mm30;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UTaoRyMK;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C9B2606A31D
	for <kvm@vger.kernel.org>; Thu, 17 Dec 2026 07:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C9B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KTe6Mm30;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UTaoRyMK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797491457;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LPwnIQxpHRhv4ndJsRx0DsWqeLVoWl+pRLDWuTVnei4=;
	b=KTe6Mm304ZvGL3NDcQ4aUfTZdsigG9IdfpbgsKKT9JjWT4mkl9qzmZ7DtmczkwhPP5Aqoz
	dkN5+UEqTL5qkFlW5sH6BEI23ziskq54/WS8b69hrPAdZ2CbzIcSSBCdvy2dk21fk5phVX
	Q5AwkvT7TMO6ubG39EuQu0EBCZbk7mQ=
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com
 [209.85.210.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-6-zJQ6SjODOIKvjn67j731zQ-1; Thu, 17 Dec 2026 07:10:55 +0000
X-MC-Unique: zJQ6SjODOIKvjn67j731zQ-1
X-Mimecast-MFC-AGG-ID: zJQ6SjODOIKvjn67j731zQ_1797491455
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e3d18c5d8bso572523b3a.3
        for <kvm@vger.kernel.org>; Wed, 16 Dec 2026 23:10:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797491454; x=1798096254; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LPwnIQxpHRhv4ndJsRx0DsWqeLVoWl+pRLDWuTVnei4=;
        b=UTaoRyMKRd1HAVek2XBfm8ikBl5WZ5JSWC9r4Vsj1qCOO3N0PNXqFmqRERyZ4zeynT
         sSy/Ww64THQzpYOH8TcRWgcNFWuemkeliCujYrQsC0TW7u8XqxsiCuqzspAfANzUw+L1
         6s06aYw/rhYOyry3jfb0vgjEejiwSzYSmm2QkVpoaCyxJAwfaXZaMOyagsY0MbjEbgDA
         98bTKs+uqllu3+nvEUv6LeqRavPuYsTb+dbcYrniAR3R8XttFfFy0Ky2hz8Z/kYIQ3Vr
         EgZ0lNjBKS2HW2IA3CH9kK1pXgCatKQKdZhA1Ozm3ZtqzpHNztOJ+MRdXayHm134a8Wy
         b+AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797491454; x=1798096254;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LPwnIQxpHRhv4ndJsRx0DsWqeLVoWl+pRLDWuTVnei4=;
        b=ekHbR6j6bF6CKlEuSlO38l1JTGPmioj0M2hq1QjqBOme6e0C1Xr5VGZe9iMTWhxmNn
         4Nldkji3rkAiLMvmKXzD6JtUTwj8pyuxw/bPnmPjVNhElv5OColgYA7cbkcrn8ezNfrf
         kCShEXfJE28WnpOhcDuzlulpjKtnBjwj2rzDd4mgi4suBeDJnEOLEYlupbAXcjZnPrGI
         D2kgfj4WqsdbZM+4iBVCLdoivtpFGHHe1+2M6STRr2B+8ad9o/t/qdeCnYLUxQv9eqQC
         b9QrC9kDqvr7EShhd99kgeuHmjZuQ9djmMhgmvUCrMJgsgxRYy3R7uUaiI7oQGv1TmAW
         e3fA==
X-Forwarded-Encrypted: i=1; AL+hErG/HBund6fRt0SaYk4WzgE6QxgjFp2bRNgBmXsxqoGtNvj1vgc69vjCtGwnwm4WH5IqZVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWciAzpgrrZjiDTB/PjhmsdvtyggQpCc+pkMKHdmLP9BQU1/o2
	BcC8TL/J7JFty3jl6D9cMu02EpHbaLAB3WgpJNbS7kKWprfRrLBO41N8dd9lQSibDl3HxJqoxNp
	RaNJAcpdjHleIJzGlmJ3mpqeuFO93Lh4Qqr7Pt9VtVYG6bf257SCD2Q==
X-Gm-Gg: AZFdTZfoOYb3dGtwx0y4FjNZpkvOvTS6lM5kJVfX1MlJp7CyzrY1GogNZrYIGGicR4g
	bW1EStJksOgJXlMSuKH2Dpx5SINXeAqHSVTFOyjNzv/9oBWpVZcMXJLqAgHKOAlvcyencSZkY1u
	PSRdyOpu73gxGBugj4Gpk4qqko1G/l2tAh/nc7Anmto1eADwTpgpksO6iMcUGc73LkPBRKwdgyU
	9Ye7SHwUdblqSx1mhgFEVoUjAzSfRY2bO/bTr9es7ISUU0Iu0qvbps4lcSnEszudMi1YePG+m9x
	wGl6V2mZOjO/BJcqWevErsimdDYQUMPSD+4+P1DolAjsrkjB39V8ZkdAiLbaLWDEj0/OO9A25Ax
	5TUrlJmM3np9U6AueKBYnEEGXM2eE/dWNThXKrB564CFPhsvPbN2Jd170MlIKSf8oBFyJYAEpbK
	WYyjMT0FP2pUY502CpeK6ukm2lFGTxbrIcEeIW
X-Received: by 2002:a17:903:2308:b0:2f4:9703:a118 with SMTP id d9443c01a7336-2f548b6ec2fmr9099935ad.18.1797491454432;
        Wed, 16 Dec 2026 23:10:54 -0800 (PST)
X-Received: by 2002:a17:903:2308:b0:2f4:9703:a118 with SMTP id d9443c01a7336-2f548b6ec2fmr9098355ad.18.1797491449306;
        Wed, 16 Dec 2026 23:10:49 -0800 (PST)
Received: from smtpclient.apple ([106.219.132.68])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56697sm64478925ad.30.2026.12.16.23.10.46
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 23:10:48 -0800 (PST)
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
In-Reply-To: <a374aurlqqfuek575f2xdymkqlokdknazef3inl4gdo5qb4w3z@vkhnqaw2biyq>
Date: Thu, 17 Dec 2026 12:40:33 +0530
Cc: qemu-devel <qemu-devel@nongnu.org>,
 qemu-stable@nongnu.org,
 Paolo Bonzini <pbonzini@redhat.com>,
 Marcelo Tosatti <mtosatti@redhat.com>,
 Zhao Liu <zhao1.liu@intel.com>,
 kvm@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <E660E9A5-3B09-4D3F-A62D-29B620287B74@redhat.com>
References: <20261208184129.24960-2-michael.roth@amd.com>
 <18FD7FAC-AC26-4118-AA2E-AE32B7DA96CA@redhat.com>
 <3s5i27z5pr2loimoesm4lsujb3wpcezl263gb64lcilg7zey4q@4vlaze3qrqqf>
 <73E70792-63F3-494D-A41C-F7F453DB92D6@redhat.com>
 <a374aurlqqfuek575f2xdymkqlokdknazef3inl4gdo5qb4w3z@vkhnqaw2biyq>
To: Michael Roth <michael.roth@amd.com>
X-Mailer: Apple Mail (2.3864.700.51.1.4)



> On 12 Dec 2026, at 4:19=E2=80=AFAM, Michael Roth =
<michael.roth@amd.com> wrote:
>=20
> ATM I'm leaning towards just doing this for v3 as a minimal fix for =
now:
>=20
>  diff --git a/target/i386/sev.c b/target/i386/sev.c
>  index 80c4263cff..738e7607b5 100644
>  --- a/target/i386/sev.c
>  +++ b/target/i386/sev.c
>  @@ -2137,6 +2137,7 @@ static void sev_handle_reset(Object *obj, =
ResetType type)
>           return;
>       }
>=20
>  +    cpu_synchronize_all_post_init();
>       sev_add_kernel_loader_hashes(&sev_load_ctx, &error_fatal);
>=20
> though it's a bit ugly that the kvm_reset_vmfd() sync and the one =
you're
> adding in igvm_reset_hold() become redundant, so let me know if you
> think we should do something a bit cleaner.

Michael, do you want me to send a patch based on the discussion or are =
you going to?=
