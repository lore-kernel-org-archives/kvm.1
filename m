Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796334477;
	b=JpTsU+OhRMohrOLPXBIqROcKerm0GCwNyJqSJsMRw4WzeHhOJonzgcw33J+ZgaX6pKZI
	 aEyYRKBd49Ows0uJ+pSBZzwngBZNdqFIN8kVnYyf25bDxPbKKM8LNoJMzMvzMlrzWUQUO
	 GpqVwNFAsDuztS7dvkncKVzLnSbDOMUDDRxzyKhq80/3MCJGzZdMnV7Vi6n7jYL6kR2St
	 Wdr8+suzRoOyhBtNx56B6u7zwWOpco4OiIOqiYFOYwCzzaFctCpE10CLGWt+waS5eVAyf
	 OKJbZIgtridWCBcXUg6cv+p7BYfUnXLNrNlEdECc/IbTaHBywNB1jhV+Q1EdUhJ0csg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AoenQjYZP9Ot+g2DvGhyiVHkAAoh96+wePVq75BxoEk=;
	b=pyjiLT/ewUTLlHaRI0GkiXnq7oJWtB+smDriYMuOaNuhdZKXG8lCKIUmetYhHp/gOTZG
	 dLQvlyvp3lVf1R9ehdGcsOw+7jMmJpWHMflnI4a09dwLCvnSKCDWp74CWw7zuWL46z0c4
	 4XaNWyJ4n/2KFqch/kJpyi3zRJjmMifjAU9EwGD+VwM5mRl2m+GBby6BQRTMZkjdwi7Mr
	 4B2JKgoWd2ulpdiN/ZG0qsVPXw6+bSw2kwVHHIyMuR8ACbwJqj2OHX4S5F447UsiKm2GP
	 6ALlkwQWXheeJm8oqaR7lFwb8K/V3acvcnjnsc73ozj28s+cDmdI61QE+b/GUOzK5hA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MDIT8W12;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A4D606A322
	for <kvm@vger.kernel.org>; Thu,  3 Dec 2026 21:47:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21A4D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MDIT8W12
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5255770bf8so99143566b.0
        for <kvm@vger.kernel.org>; Thu, 03 Dec 2026 13:47:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796334475; cv=none;
        d=google.com; s=arc-20260327;
        b=KUE9OHrKqoqFovukdLIIdVLywRRAud1jdzRMERc+Y9URTGKAfg0GkCZyzqSIAV1a5n
         E8n/QErR2pBRJsqD6pAc6ZsUIzcSZ8FES62mP7mBDCwm7qywKYZyoKSPcF/VeJhSGztg
         l1mNEj+V3XPICgsTlGHdjWUwc/Qkl9hRY+dIW2ihzGUZKxoKXxd7ROtfYafjvzeFjx7D
         9kUzwjhu13ELVCArzKcH8YpND+o6lZXyM9RUwraOm9/t+Vg7iapzSRmW/Aqqnx1bTQZL
         7b8OCLsukG7CAgxGqBYRAK5N8x8O5BoFGn/HYSahmibN6rlpyjT/CaMuZ+ejYumOEQIg
         JeUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AoenQjYZP9Ot+g2DvGhyiVHkAAoh96+wePVq75BxoEk=;
        fh=UARFrE3w9PoCrpb1NAfTGXP9UDfZXLMb6odYyx9lnQw=;
        b=oYaRlSra2Vj7HtZ+u+ZkvI9O/Ai3Y5IdEEYdzlTtEJfEy+wAXSj4a+srx6COPMffOK
         0EeCsWfyfEoRtUcf78yzkOk7x+lV52vy+CdtB5DaoLR/QlqVYc2x6ukoFJE7AqCycCzt
         gALp96bPrAx1hTfQM3urAhcW/h08Ptu4JEyU+FME08bgfWOgV4rtLRogwECxsiMJs7oQ
         Xnk1F3y9lxaHygO+lE3dN99vMIMbAj3Ccrmr58kPkVPknxKaH1VclRCGFMe9zv4o565J
         YJxH+8I8UVGv+fYOeCe42l964ozBKvXW7wIz75Y4dxlJ/aSlVnsJT/1e0kCu9nfa8wZb
         wK8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796334475; x=1796939275; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AoenQjYZP9Ot+g2DvGhyiVHkAAoh96+wePVq75BxoEk=;
        b=MDIT8W12mA0TGFPCck7QC4eeeEHNl9/yxH+r1jNTzJs+fDsTTkhKH273Ij9atV2Lqq
         SVYa4c0TcYCOt59NYBEpjy+EpYtzhzMFjeoqA4RXB23WIZlMVcMFdOfsAJbWj7dhncd4
         WTtYMQaFAc0mJ1MZwOrJipOHgn293MrI2/5i+52UoZ/AcLEsPa2uJS6kmuwEmAZwWJgt
         A+qI65Jj2dpMM8KN9Qwl+LgkOqSKycrBjCS/H6pvRPiXuGNJwPtet16k6dD18QpFsg9j
         Qf85AywOlkmG/gS6I2pUkj4P439ZrcAGCzIAP5UpA79n/tJ3Oy5UR4WpwOie8/bs8aqS
         375g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334475; x=1796939275;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AoenQjYZP9Ot+g2DvGhyiVHkAAoh96+wePVq75BxoEk=;
        b=oFDTK5/wK8tgKa40sZ6gRkEa4w23x2B+x93bMToZz5PNdm/4k9YKKit09ufjrYd892
         czGbv2t7F4CP/BoXBcfKW+4WE2eIZb64V6jfRQbZfL01jcNML7cSYWX9ONosQonm4PUa
         5++Et8mw5gsjDxl/Yia1qvIB+Na6uKE8qzws8t+imPqqWi7lW7AsbAkAvv0+gRLlzaif
         lrMKrtYVKMC131durMgKhKOuRutGM1BfYMzXE6b12zWyTjSX5RzPiBkgk4mtRvKUoFjM
         obUV67eJCwvnBkI+pnUrDzfrCy80NwTGaYna+Wfn2IJQVO9az7lScUmp9cD0JStMt35N
         rRvw==
X-Forwarded-Encrypted: i=1; AL+hErGhdLWVuI4q9TQusYd1jc0R8ixA4eTjcrPddzedZxI46x4z2nYbxzuvegl0iOCrjDbxod8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IGtBnklc3Lkon5NPKymG53lQ1iigXwWAXhBepOOttzQw8FLVW
	KZhAfKfr0qNKEt2inJ/fu+SFe1fKhoq7GqaeMpRpTP0sraT/8huBV42YVnXd5H33j9FA5xjQ8bW
	Hfklqw8cm5T3CQR5gLNPP0ijhjrLTXAJQY4FIfTo/
X-Gm-Gg: AZFdTZc5bopMM78qibxOD3YseqqFoz5L2ae34+yderM35Q12M7k5k/Fv4jwmBtfO2Bz
	dCnfl9vKSvIs3+OJoH3yjsx57merM03pMLw9neLJG8d6dwsLmf6CaPqfkT8COSVuDy7/h8sWD1z
	FyNkaT05Ar3QJA7RQRpkgX5yn3j8DgfAMcX/vbV6SU7On7CuRDytW5dHBZ0+VWIOJ0DscvMGYBx
	I/ft63Cos+KKSh/3MlItBK3DKQ6jcWrvhz7IOGU6VLFRoM5PGJS3BvqNScKm7hGiXzemh7IzUgU
	E9ILrsv3HXYs+IJVWONMvPc5F7wdWOHUveTNy9klyV6VBjIknE3vJ7GKym2V/DPGNEUgKnkH2pi
	7aDGUCtBKoGH1Qthehv01zLd3rJqDzId8K/unHXVArNJhpPr7fsERyGN2QfvqJDMHvxJKiYi5k8
	tWYPdQ/osrG9FdfZG52dPgc5W0h0McPFcFA/vOoOC0q1rNWO+1nYWIItjIAIPHHXVGcyicT1d9Q
	VCqBqTxAyqdasjfxTzXcWDVJhTUC0Qp6g==
X-Received: by 2002:a17:907:3e9a:b0:c48:a838:c17e with SMTP id
 a640c23a62f3a-c52490832f1mr282691566b.14.1796334475309; Thu, 03 Dec 2026
 13:47:55 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203212054.2957430-1-jthoughton@google.com> <axHgyvVdj1H76ShL@seanjc-mac.roam.internal>
In-Reply-To: <axHgyvVdj1H76ShL@seanjc-mac.roam.internal>
From: James Houghton <jthoughton@google.com>
Date: Thu, 3 Dec 2026 16:47:17 -0500
X-Gm-Features: Aa3M54rIxSWJUXk87tlkVc5hTCFT96rx3BVsZjLER7TYt7V-wNN8a4iB8PJAKeA
Message-ID: <CADrL8HUN9tO_3wOnU0hRWEK6nRJq5bCGWOq2digU9zNy8GTm8A@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] KVM: Don't let dirty ring resets pass dirty_index
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Peter Xu <peterx@redhat.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	syzbot+55eaa971f4924b62c9a5@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 4:36=E2=80=AFPM Sean Christopherson <seanjc@google.c=
om> wrote:
>
> On Thu, Dec 03, 2026, James Houghton wrote:
> > Fix a userspace-triggerable WARN in kvm_dirty_ring_push() reported by
> > syzbot[1], and tidy up the memory ordering and annotations around the
> > dirty ring indices while in the area.
>
> ...
>
> > v2:
> >  - Rebase onto v7.4-rc5.
> >  - Selftest: clear the bogus RESET flags after verifying that KVM doesn=
't
> >    reset them, so that they can't race with KVM pushing to the entries
> >    while the ring is being reaped[2].
>
> Doh, I was just a hair late in giving an update.  I pushed v1 to kvm-x86/=
generic
> this morning, with a few comment tweaks to try to clarify some of the sub=
tle
> behavior around updating the index.  Can you take a look and make it sure=
 I got
> the fixups right (and didn't break anything else in the process)?
>
>   4be77a92049629483a5ef993d7b76f6a7e914573 KVM: selftests: Verify KVM doe=
sn't reset unused dirty ring entries
>   5510a1d5371805ee0d77876f7f8ae904b792ea33 KVM: Annotate concurrent acces=
ses to dirty ring indices
>   32299d83582a9f7df297dbc1e3dfed30e009f3cd KVM: Use smp_store_release() t=
o mark dirty ring entries as dirtied
>   1a56dadc3c69b8ba654f9b12f3397dc7d451a6f8 KVM: Don't reset dirty ring en=
tries that KVM hasn't pushe

The fix is in there correctly, thanks Sean! Your other changes look
good to me. :) Sorry for the unlucky timing.

> > v1: https://lore.kernel.org/kvm/20261117212913.3634487-1-jthoughton@goo=
gle.com
