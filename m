Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030057;
	b=G89AbVEOk0TTIvleiO4xdMc/Q2ixkCQb4VLiEBsYc7+3jNLum/jhm3KfwlkV/cKLEAcu
	 fizz0rM1YLGwxh+K0vBGSg/0HnIfeli3MImgR9lAt1WX71tLjtvxPNdViK0GoX2RfFG5E
	 PONQ/5z/TPDDleHpCYVcYLoYJslRbKly1mS4g17+2i6Jjuwvif7PJLNAgv88kVvDdyJm6
	 0Wk0VpoRBrwaxyXd6REl5dDqoTdOZ6bkwNK+zQPCmeXoYEVNlXp88uBe2Jt2blNV0GDmk
	 UK8dkhxlkoaGv9tQPVB9lAi6Dh5z1z9f7MenV9Jd7VVqolKf9QaiJOgRpGUqYY0nLJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030057;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=mMAdpJzWA2qst8MEieKBTN7LC/e0t2onTMZhBZbSFvo=;
	b=R6IV9f3aDDK+ejcb6+l5jDjVf3FwICMIGEPDGQaQjRS8TMDtynpXcXWXmkEhVL/Y1sCO
	 jTVs2Wp4xdtNFJ7E+vlv047i3dqeen4mgn6Jj6ns+lbafEO3HKgSqjYTgT/8SkB8WuM/4
	 0kFcrYrF36eKoiZ4g6VbepCHTsvhHtZcijJQj1P2byeutM97ocIIMIV5NkSe1m96P8rfx
	 iwgEAjzoHPPbiA5Q1VL0M5dGsLWeZJOnxStimKPyUh7cv5ITmcztZJXYkxTIwqIgE9kCB
	 HdBzFi/e48WWbJFUMjAgwkH9j2OIB6xQtbBKPeRkq/QzpMKSDrK5fzBOk6xAx2YGDHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SreeYlhk;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="XPm/acqT";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB685606A31A
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 12:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB685606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SreeYlhk;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XPm/acqT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798030055;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mMAdpJzWA2qst8MEieKBTN7LC/e0t2onTMZhBZbSFvo=;
	b=SreeYlhkDQo/YRlFYp8JQaNRvUqSNKYWls9cEIxPHUsxnz83s6vRnB7IFqUEqQlDByNuAb
	0aw7EOVqDxjGgRBbfpi1N3u8QS0I09GCSYKMkwNWd/2I1eeDg0oBDWY43kAFm94ft8+D6H
	Rmm/dW2pcsBLeyq0NVypdA0EDsZab3Q=
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com
 [74.125.82.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-75-o3Qw9K7DNfipUIhBCmq-lw-1; Wed, 23 Dec 2026 12:47:33 +0000
X-MC-Unique: o3Qw9K7DNfipUIhBCmq-lw-1
X-Mimecast-MFC-AGG-ID: o3Qw9K7DNfipUIhBCmq-lw_1798030052
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1c68ac7feddso2872274c88.0
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 04:47:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798030052; x=1798634852; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mMAdpJzWA2qst8MEieKBTN7LC/e0t2onTMZhBZbSFvo=;
        b=XPm/acqTG7cui+/znQHBMqBjMPOHZBsoc5yU6MvKZbz+WGnMiuXAt0Yne+9srlzb9Q
         7ZWgbEujtVZks064YZcVjEOCGdXtAkHPW+vV4f0Hwxdh77wqtCM9svkXYSX9wXNq59xL
         AYl1IDVlrlkEYX1YCIQtZ/9hnAua4brJrlrvXQU1cBs3PAfqBGrIiYxF9l1K/LDEHiJq
         jDrxe1zteUSVLys2vrrH5PHvG5hvrN3tjam6NkXEz4WgCG3gLHy2GQ9ToSSt7H3SPXRy
         DBb0VDomBcEa9DWdRraJ1FGQt7Cbj5Ku4XuI4KRPEPjBuWRryODHQCN+W8N5R/Lf4z6Z
         3ylQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030052; x=1798634852;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mMAdpJzWA2qst8MEieKBTN7LC/e0t2onTMZhBZbSFvo=;
        b=QIocuW805K5mPfNzWxWpr7Z5ruaG9mYT7LjGvAJIZ3avY/tU0N1oWNRIWSQA7kQQhN
         Woc6gGRk9JJRZCG3UZ/CKbNXChOfcke0ConffkpQzHM/qZVcaviN5bDlk0A57jfwQN57
         ZtfoSql0sNvEEX0QNcbCSJBCZ7Hz9jrL9GCnNAUD35EbpN79N3pVIHEn9eS/I8TbvkR0
         FEi8rsgsnPBKG90T9jbmZr5Zb76ma7XZHlyOMG4UQG1+IAOyYOBTuINV/7wzWEgHoSbQ
         39p++TMF6jA6ltOTuTJ63uEQRA04g9P+0erR0fjKo9/BRywbMUpWCHPOx44fdhbwEhma
         vCoQ==
X-Forwarded-Encrypted: i=1; AL+hErGQKHAuR9xbZHfhjzv++uE1mkba4dSYWpKvM5bnfn4wI08Nep91wctQeLgOcVXIg/WTu0Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uG417ZLvn9m+eodm35Fr3NMG2i+sqKRy9gO/L6xGpLHkZBSIXhd
	xl3HZFOKTf4I1yihQdkV3V0ZrKj+7lshr9UgQCymgvrkLvj2LxpvZteBXknxldNefJ4YOtMPFs7
	3DIhFmxCv5/4P52kJgaAMqyKBlU0LXRizP+4cTtkHLUfoDWSu9KjzWg==
X-Gm-Gg: AZFdTZfXzpWTxCjKpCghsrUZ0pCeXoAqpqvisTqen/b/WjzmvmNfjVfmLb+vYcAJwtN
	4NrwMXpnVNIQNbANdDAT229SMU9X89bM3KUKS54CJykJiCpguXDcB3ioDnVEvj+2aY+o2BDONFa
	AjKypUOl9EUf4cSrY6tpmI+RrDbzbG0JVybCj/b9AMgYq9XvjnDMz5Hi1baA8hJ2FYcMeVJ7hnc
	2hjqB4f3E5YlBV98x+HTIRtlI8o0lI/7DCxAzlhCz7XaRC5TaDVJJ6tdrTfmFEfOf3D/5yCc+JF
	MoelWvNQ4Au3xHpqQR032EwZTjNUXB08HGeScYBBuEPSBE7FQUq5EZfNkmOkWLYqsTVZ3oQycD3
	rSKWdoVdrJfvLXS+VloryiJUdzUO8mHc1IHI+0rJ2hVRuuvoRq0fzrLnXHWQhQCQ4UkOI/xpjde
	/E8ID1xn0x9wrLYboG368hPILaqqRZYPkUSJFlBA==
X-Received: by 2002:a05:7301:9f04:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-38b1829e054mr7395958eec.14.1798030052393;
        Wed, 23 Dec 2026 04:47:32 -0800 (PST)
X-Received: by 2002:a05:7301:9f04:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-38b1829e054mr7395917eec.14.1798030051829;
        Wed, 23 Dec 2026 04:47:31 -0800 (PST)
Received: from smtpclient.apple ([106.219.133.207])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm42548977eec.18.2026.12.23.04.47.28
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 23 Dec 2026 04:47:31 -0800 (PST)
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
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.5\))
Subject: Re: [PATCH v2] i386/sev: Fix AP launch measurement across
 confidential reset
From: Ani Sinha <anisinha@redhat.com>
In-Reply-To: <ynorrog5kzkphc55grml6rvvkt2icphhlgdsvl4rzhclrgtw4l@pms6hohhmind>
Date: Wed, 23 Dec 2026 18:17:16 +0530
Cc: qemu-devel <qemu-devel@nongnu.org>,
 qemu-stable@nongnu.org,
 Paolo Bonzini <pbonzini@redhat.com>,
 Marcelo Tosatti <mtosatti@redhat.com>,
 Zhao Liu <zhao1.liu@intel.com>,
 kvm@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <951C0C19-E6AC-40CF-BC8B-09ECAAB62312@redhat.com>
References: <20261208184129.24960-2-michael.roth@amd.com>
 <18FD7FAC-AC26-4118-AA2E-AE32B7DA96CA@redhat.com>
 <3s5i27z5pr2loimoesm4lsujb3wpcezl263gb64lcilg7zey4q@4vlaze3qrqqf>
 <73E70792-63F3-494D-A41C-F7F453DB92D6@redhat.com>
 <a374aurlqqfuek575f2xdymkqlokdknazef3inl4gdo5qb4w3z@vkhnqaw2biyq>
 <E660E9A5-3B09-4D3F-A62D-29B620287B74@redhat.com>
 <ynorrog5kzkphc55grml6rvvkt2icphhlgdsvl4rzhclrgtw4l@pms6hohhmind>
To: Michael Roth <michael.roth@amd.com>
X-Mailer: Apple Mail (2.3864.700.51.1.5)



> On 21 Dec 2026, at 9:04=E2=80=AFAM, Michael Roth =
<michael.roth@amd.com> wrote:
>=20
> On Thu, Dec 17, 2026 at 12:40:33PM +0530, Ani Sinha wrote:
>>=20
>>=20
>>> On 12 Dec 2026, at 4:19=E2=80=AFAM, Michael Roth =
<michael.roth@amd.com> wrote:
>>>=20
>>> ATM I'm leaning towards just doing this for v3 as a minimal fix for =
now:
>>>=20
>>> diff --git a/target/i386/sev.c b/target/i386/sev.c
>>> index 80c4263cff..738e7607b5 100644
>>> --- a/target/i386/sev.c
>>> +++ b/target/i386/sev.c
>>> @@ -2137,6 +2137,7 @@ static void sev_handle_reset(Object *obj, =
ResetType type)
>>>          return;
>>>      }
>>>=20
>>> +    cpu_synchronize_all_post_init();
>>>      sev_add_kernel_loader_hashes(&sev_load_ctx, &error_fatal);
>>>=20
>>> though it's a bit ugly that the kvm_reset_vmfd() sync and the one =
you're
>>> adding in igvm_reset_hold() become redundant, so let me know if you
>>> think we should do something a bit cleaner.
>>=20
>> Michael, do you want me to send a patch based on the discussion or =
are you going to?
>=20
> Some elements of my original patch are still needed for the non-IGVM =
SEV
> reset case, so I'll send a small v3 of this series that handles the =
IGVM
> reset as discussed, with an additional patch for the non-IGVM case.
>=20
> I've taken the liberty of adding your SoB as it's the patch you and =
Gerd
> tested but let me know if there's any objection.

Also this patch is 11.2 stable material as well. Fixes a critical issue.
I look forward to your patch.


>=20
> Thanks for the testing/recommendations!
>=20
> -Mike
>=20

