Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797611933;
	b=Rg/gEIbUMdqVPCLIRCgUkV2kozrOkCVXPvjdhnmVi8uRgN0SdJAQ2ow6e8yYkSY1xy4T
	 Z5/U3u2NLsifi6zUSYnU48aozxA/3G8WZvv8QxhGBqzXcLE08XnvEYd7MJkWQqj1ui69l
	 96YmNYwgx2EBAvpBTz0Zw+UD9se5haXet5iSQjbIWrK3/oJceVBdBNM+zDy7nPn/IJvqk
	 N4p0hw/6VK9fpRfVZlSyRpSHLvncZs6p5fhR2KNBhqi9s0yOu23e+o4BEH85+YEI1MVt+
	 sN0Ma75uiImbZAylukiREEh+znvrtMnWPFP7fIfL7GHyvmaEuLATtah3JeB7pxez6jw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611933;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=76BZ0U6k6Y1uYwiMPcyjYPLVCRfxDMrePLava7UazSY=;
	b=EeKQ4Q4iW0IS2m6KzoRcz7fICR2lDfKZspSRtKvsQHNo6XU+8xk/8hKeQQideUy4SRuW
	 e9FtwNCjG3pff3zWj+EPSO0vU2jVV7UBN92cPKPslYrgnFblXRzT4QQXnum7mnre8455m
	 XY/HsdCkvVLnOZt4L+Jlzl5RvfU1H0aA9ohm7Rpx9VppfOw/68I3dAsF9TW5poCTich6X
	 Nw3v3dA9PwWvSILxizzU6ofH1J0+x+cLbCDe5+eJPyTGmxhdZvlrgpHb/m2JxemxNEa3e
	 R4bqojW60j0cWDZWs2zwjDIarD/rh+noENr/Milm9n9bbKD8tZ08zc73ZaHrWdkFWXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XUslVa+A;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UBIhtkdO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CB71606A32E
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 16:38:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CB71606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XUslVa+A;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=UBIhtkdO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797611932;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=76BZ0U6k6Y1uYwiMPcyjYPLVCRfxDMrePLava7UazSY=;
	b=XUslVa+AvbD77hJNqhjCq14lj3uUztuMnsF9k1zKWn9oEfepzni+/L0NdqTWLEkTZKDodG
	juO48So4rhzV9Qo83bPX0rAeLsIGC4wSKTP+UE/l7gf3HC7sZQcTJRnKu25Dsm8DHBIqZb
	5tlHJyVT+dJ8r1ceUqvu2E9O0nyrdbw=
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-590-H3kXY8yeN6-qThi7N2v9ug-1; Fri, 18 Dec 2026 16:38:49 +0000
X-MC-Unique: H3kXY8yeN6-qThi7N2v9ug-1
X-Mimecast-MFC-AGG-ID: H3kXY8yeN6-qThi7N2v9ug_1797611928
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f52b177bb7so29465255ad.3
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 08:38:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797611928; cv=none;
        d=google.com; s=arc-20260327;
        b=jCVsdYbCYTLOWogKeqPvDGIozMtQxmj0YKdWJWjEpptC6Du7lCY5GTGh3epKXkyRrq
         xtUuMG6MzHtXcUoW0CuqukrOYUX0V/vOlLdMn26mUfgEomUqz0pVmsnX8S0rkuIM+s9y
         s68i4/q6C7hST5P76bGdBVXh/UAWIIEO6h87j+5QHebY2c96DgFeTxfqFdn7QEJ7HURn
         7xc5q1nZNLz71CEw14ER/wt7NCrI31wCnvt2dmzSTA70NC72shwYlPXNz3wTmnoOZ4Fz
         0Snc16IvdEZeP6lYVocmkFAC7g/QtwhOOB8LHw0F9aMWFx/rklZzZg2tKyKCM8nLRgYF
         VZwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=76BZ0U6k6Y1uYwiMPcyjYPLVCRfxDMrePLava7UazSY=;
        fh=ZLYKMOoUVoWCPw6wJs+LrC5s8vrsXlkHbk4ESnV+hR0=;
        b=cAJmbjpar8ZxCeHJ2vgIHLK4r+FpOzI6z9Q3xDsg8V0M7fE4I844jy2tRgErBicHf5
         3hlpbWGFwCeIIOEYI3ruWd7l8Xb96gwj94OOXiVD3z+zPaI+ilMgwohLEG1uKXn+YW/L
         4xo3JrILcSM0A/B7nidy/8SjEse6/H+aPn7l3bWoCXVeNm8khjTGF7axgQCd8q1expI+
         mfq3cnjgSG0Tq2JEsMDVnshMJ8GOGA3SJiMUDGn98HdGaKLIJT3lfc4dc4OoZDNHAy/w
         IQutWdpszSFLvUb2F9bibjz3sl4bquurQn5L45Ny3aZX4x0aMgGW0GP4P/p/V7CBSoRX
         6HdA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797611928; x=1798216728; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=76BZ0U6k6Y1uYwiMPcyjYPLVCRfxDMrePLava7UazSY=;
        b=UBIhtkdO5TDEZbqzURxVXpXy+QXAtixHeSIYBBjs+3yLtT2l/tVaq62AvKdZF4SUld
         7bdO6KnSdnylIUFWnXTL7a1mW+dLrib+k3cLs1tmXqK/cENy7Ztpv7iqbLYxPEjaCN3n
         W9cptV7ffO9sM7kxwTr04D3IASE/eH4SkjXwDY+nCbful3AUt/8PrIMI1XAVTwABE8uh
         WJy9h5NPp/kze/IOSeN4ZnWp9Uo3A/qayRMjOP0pG7Hoe5QZu5rRuG6cMIokUrAvSGK2
         OZtLqBd8DxjuVc0FsJSlmIw3nJkhPOMN50pDOVyaOgtyi5w5aAompz0UhDlb8cp3SCEa
         P97Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611928; x=1798216728;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=76BZ0U6k6Y1uYwiMPcyjYPLVCRfxDMrePLava7UazSY=;
        b=i1xAajdNV8h9KdffS3EcH3h8ww8RinsSK/CEmGXd14Jmma/mjl39AAM6COOSq0Hlsi
         U/YLo0vS5emm4fiQ5ZVOIrdr74EHWCDW+oVCOyfRyzp8XaJVJMd3X81aEBtZavupPOJH
         qSs0JdD+fOxZPrm5dKe+100KCPwlV1XU1jNc/eT6AZUhR5jfM1hNW8CGpSJW2wYr+13X
         CBI9OekX1ed4RBR1hnQNwa0nkKeKhXSrd0KEmUFw8GTDyzF7UOWsn8isZ9Yw46U/LPZS
         7x+bB9jH0/apiXz13R7Odffc5DOWyDpym2W6V+gl0jaWmNL8x0ddjq2+NGeCGUbF2y9m
         zElQ==
X-Gm-Message-State: AB4q+uEM/4hPCnqPaALdb5SE+0id7aPzTEZWln+q9exVjlOourT7F2va
	/+drQ5Nam5yoNlYGgZg4+yR1lFnchEcaCEey3eZWHmhOUGI+7VN4vBE7iKAjfh7QAHpX8cWnVxu
	bRyxctTscmqLEcKZuDJKNxV+bJgshgKyEG6c47s1xe3mX6QlMmeUO21Bfoxi0bwl/zYZsrnKChD
	/lHfAYi92hbF0bvy4SWUAtNbJtswJG
X-Gm-Gg: AZFdTZePP0y468Hk1871RbAlUmK523pa+jtSUcPmH7ehJR8XpWM82XNc2QkBjcVcUAl
	yH1Nz/521zMWEB8NbWWpCgWR408p2WnomISgrAhcSuVEyDHYn/xu/88RgXNLJlGUUgzp288nGXx
	LkRUjHJu2Krh7wR1ZxxFE0Zh8mJNiGaCObeic12qoYGzw6zRk59VD86SMH5r2w1tHl47aQSWSfR
	so/I8tbL98Q0BH9Lh9tr2RlaQYC7jPtXzGls0cGIiBo81O8xyyUplr73SMPS3XZcvaNV6mTo5YY
	bdpqKqy/EOe2atRiIaGAmg7pSQBobfo=
X-Received: by 2002:a17:902:f684:b0:2f0:6b8c:deac with SMTP id d9443c01a7336-2f56b3e2f27mr29633805ad.4.1797611928066;
        Fri, 18 Dec 2026 08:38:48 -0800 (PST)
X-Received: by 2002:a17:902:f684:b0:2f0:6b8c:deac with SMTP id
 d9443c01a7336-2f56b3e2f27mr29633355ad.4.1797611927365; Fri, 18 Dec 2026
 08:38:47 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210154702.50581-1-borntraeger@linux.ibm.com>
In-Reply-To: <20261210154702.50581-1-borntraeger@linux.ibm.com>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Fri, 18 Dec 2026 17:38:35 +0100
X-Gm-Features: Aa3M54qqHGqU-16DiwcEPDG1R7EAXxmxdAytCfbaZOOwxkGMc1jOpaTNTxsiHC4
Message-ID: <CABgObfbKmk0meaz0mC459ViZ5niC6nCTC59VbCD3a4AMRgQHGg@mail.gmail.com>
Subject: Re: [GIT PULL] KVM: s390: Features and fixes for 7.5
To: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: KVM <kvm@vger.kernel.org>, Janosch Frank <frankja@linux.ibm.com>, 
	Claudio Imbrenda <imbrenda@linux.ibm.com>, David Hildenbrand <david@kernel.org>, 
	linux-s390 <linux-s390@vger.kernel.org>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Sven Schnelle <svens@linux.ibm.com>, Christoph Schlameuss <schlameuss@linux.ibm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Marc Zyngier <maz@kernel.org>, 
	Andreas Grapentin <gra@linux.ibm.com>, Gautam Gala <ggala@linux.ibm.com>, Nico Boehr <nrb@linux.ibm.com>, 
	Yvan Janssens <yvanj@cyber.gent>, Yi Lu <amatri@whu.edu.cn>, Jens Remus <jremus@linux.ibm.com>, 
	Friedrich Welter <fritz@linux.ibm.com>, Oliver Upton <oupton@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 4:47=E2=80=AFPM Christian Borntraeger
<borntraeger@linux.ibm.com> wrote:
>
> Paolo,
>
> please pull the following changes for next (7.5). The branch is based on
> Linux 7.4-rc5. It contains Oliver's topic branch kvm-arm64/sysregs-s390
> (merged unmodified), which is why there are some arm64 changes in the
> diffstat. These come via the kvmarm tree as well, so git will dedup
> them.
>
> There is no conflict with current master from my side.
>
> Further s390 fixes for 7.4 are not part of this pull request. They go
> via the kvm-s390-master tags.
>
> The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa752=
44:
>
>   Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)
>
> are available in the Git repository at:
>
>   https://git.kernel.org/pub/scm/linux/kernel/git/kvms390/linux.git  tags=
/kvm-s390-next-7.5-1
>
> for you to fetch changes up to ef4fdfd1713fe14064e974d45737c83aa218d93d:
>
>   KVM: s390: Fix stale comments (2026-12-10 14:57:02 +0100)
>
> ----------------------------------------------------------------
> KVM: s390: Features and fixes for 7.5
>
> - some selftests for fixes that went into 7.4-rc
>         - vsie ESA mode
>         - ESSA migration PGM_ADDRESSING
>         - vsie validity
>
> - arm on s390 system registers
>         - arm parts via topic branch 'kvm-arm64/sysregs-s390'
>         - remaining s390 parts
>
> - arm on s390 host interrupt handling
> - arm on s390 feature handling
> - enable hpage by default
> - Fixes
>
> - s390 changes outside of KVM, routed via kvms390 as agreed with the s390=
 maintainers
>         - machine check handling for guests
>         - host interrupt handling for SAE
>         - perf for guests
>
> ----------------------------------------------------------------

Pulled, thanks.

Paolo
