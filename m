Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797612176;
	b=gSmtDdr9tp6fUQqs/vW+eYxAWiBtcaNsUP8dnuxLcCOZsAjDm4RYdtBt8KVANd0/iNJH
	 aR42ZsZisyKkiujzXdZVzaRQjuId3GVlsz0zZz4IflfKFwGK9Gnxu85JfISma7XqZupo2
	 mrYncWk2rz77kIhitxxfcf6Vb7Kon/Nh2eiCKqeC754rYJJdgo2nKc7jqxJtdVyKqVHo6
	 YyYJs2J4Qz/ZWityNpi3HXUy5ep171qc3ouNK8+8PN/LVXNFrxNxoK9rPdO7RXnM5BEbB
	 4icL8mmVvpyVXhZgA2Y87MEb09CvsZb9t3JBRsSTumushzbIBkn+pj7Fh18CmeJLGAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612176;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=9DVI4yUYAPLqtAO7TKpo/XMlUfex/06M0i+Gh6XlxCk=;
	b=iXnKBzeldMbcftAdUaT6Xm0eWT2X8ladbPFLukrlZXB05cQvvcIhtfKDkJD3J17cKTZc
	 EELGvBs7jbcB0f6C+sQxX5S1BgcKxNmSulUEllKdiGRfsaSUVfyuWUjAPzuaz9lcZylOn
	 mbM23LlzTF0BSRumHbNjSpmglrF+o1YM+vmH9NhPD7MFUym08LLT33/wYEXWBAQfwmwN2
	 21WHBnC8WI/5lDkqwuA3+gHJQTOrqe2L1djFbLuFMa4OIV3kIlnE6WhKozGyVtgC5HgDt
	 B96QLKTFJwQHvHhglCXz4mmbK3TPaM8auZWmXy38mM1m2Hj6eieEH39jNGL5CcJvWjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KexKn5Zn;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=AUn6K+oi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 261AF606A33F
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 16:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 261AF606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KexKn5Zn;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=AUn6K+oi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797612175;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9DVI4yUYAPLqtAO7TKpo/XMlUfex/06M0i+Gh6XlxCk=;
	b=KexKn5Znd48bdchDaOG60wtacwEPXADXfG3+0SY+AqC2pHK5T8hhheb3fNQ4k8mltFAEzd
	7glDadzkZPtwvh/81XwrhkXgFpWzJQbmnJXb2leex+1yzFL+JpN/9MprWfFxlxvR5z8XMY
	QZjf7uCgnMBj4Txk8UVeXF2i1ujTJ3Y=
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-367-vuUzgyfyMQSFUecnhb0_Dw-1; Fri, 18 Dec 2026 16:42:53 +0000
X-MC-Unique: vuUzgyfyMQSFUecnhb0_Dw-1
X-Mimecast-MFC-AGG-ID: vuUzgyfyMQSFUecnhb0_Dw_1797612172
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b95ced7c93so2530846a91.3
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 08:42:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797612172; cv=none;
        d=google.com; s=arc-20260327;
        b=r5LTq3lF2jMHUU+87kg40CEbTEjRi1hIQAuma6jy4UDSQwP1hq7F3t7o9Ua6UBk0V/
         SJ/RECcgriMyRGJwFU5dA29uUe5bSBJJxDqlQWfJm4Mw+N7sPASfl+l7+SRxBzSFFNn+
         5fFltqXEcsbfsSt8Xz98frmQRF4J1y6k1K8fMLhUeKjI28wuN0dq5HKEhCqKqNFsvC46
         /AgbrzK8MkR32DfTADc3/fmpzwiQrpos4xUHYQYjPrjoPoufVPSQTi0AX+AXoDLUHl3h
         V29nusFYFOxkL0ASkISZyM1ybQKHH8zHYpcirhVpjUvvhyeq1ktcGr2yXThanJUpZS3r
         5NiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9DVI4yUYAPLqtAO7TKpo/XMlUfex/06M0i+Gh6XlxCk=;
        fh=lubMM3IH5fbuexAEQkq0dEJXwjYcozxCOtOZRawVFMY=;
        b=H0ER7P6K0FW9IVcGwmufpO+NN/600Wr0PAfXxTKTVZt4U3ts+JVFHTKITpn3+Bx2YU
         WVFFEImIKnDsFusnIJAyaJLEi4vuA7+xe0W/6zfCqFHC4hzhZAOo2WAf87RWoysPEAD8
         X/yE9nBSR6h2Dj+mG8NYMjdFW4bgu55umUqINI0gjvj7q9AxU0s2HYErqHIRbqlCYPqR
         wotRx+/qxxuXd/1GlMzRo2R7Np7kKduvfpLo4lBAkVKU59Pix/KrsYi/WCVb7Pn9D5jw
         SM5ViRXranRe/c9R4cPuesOcTtaSY0D496J0dKKpHt5HWD2MYlVEDFwrryTrsrvM82YH
         yTbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797612172; x=1798216972; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9DVI4yUYAPLqtAO7TKpo/XMlUfex/06M0i+Gh6XlxCk=;
        b=AUn6K+oidiYBvB7V32en2r2TBBbJjltXA5oxmR0/h3dZrb0hrf1mWM3+eVs+j4sFFi
         VAJigXyRJJYDFj/wgRAWKrX09pJCJpztoJyCO7BmfdvW3BvOTGtfqsoqZl+L9qeQTV/L
         J4eBDolR7Sc32DGGvrrdEtklsswkPL4Sho0dmyfN9jQ7gOEQcZPHlvx+6opPfsOxkBg6
         RoBt2m1iWBwiW/LY8Qu4Ay4MTEIvzjhbVWA6/job6eb+MnmZyn42Tt/pTQqv6iy61gPs
         AOunC4iEQHtFxxj1v72m5UXazIk8d98etOtEmF7XuYRL+O98dSZEnnU/lIRP+a1ppIgM
         Rmlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612172; x=1798216972;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9DVI4yUYAPLqtAO7TKpo/XMlUfex/06M0i+Gh6XlxCk=;
        b=na3VLOsVAbVbvsGORyTc7g+mgR8fKyDPOpaoi71dw0dxKkyIbiCJ0+oCvI0InJP+PR
         XC3ud+tmgzxJCVDv/fmWKU5dHqsbOUOZ0L8J75qYki+Gq0yIhXAQZJjOfAcgNpnwRjUt
         ffVL8/GDhGRCvAoMApbgF/m12d6ocodt2ItEq2JwrALV84Z36DSUQMp/Oynx0DomCpAd
         FJaA7fhsr6I9YjqXeAMpeD1E0aa03kCv+UijufM6zibP0ZgzQQey/ZGb+GPmVWVHLEGU
         jf8cYyzGgJ3GTkgfMAJmCSpVBJUBYjEaGf1FbcCDbQBZ9k9NkoVxrmNBiud+d04FZeBO
         Bl9w==
X-Gm-Message-State: AB4q+uF+uj2OgR2Gdeyo/3oH/IJ0mKuF6t5CArZdg4ho9qbL1Kfv2XrS
	but4cAdHAbl7E5pKD+e/NYelTKRZ0znLqLN5iSfBiCGlOt1WMdgCTfFcDjkNDA7+u5GYpVoZ7Ci
	Vz5t2mwcF+epS8v/uv0J7ezL4fLOZ3Mj2APZgA4p+QOp1a//vHiS6sPAbRyGnOIf3W4t+UONzW5
	ccmVZLJaj/RiRkSkPL0lnvYcrOJp1F
X-Gm-Gg: AZFdTZdeOGpsGueF4KlJlUVtTDQDCbed1L4mAyyoRwGXDhiEgRdv8EVqQFGuBcGKMwP
	UiSUVryQ1fU6qmyjEdWIFGKJ6yvHUBnPuA7zBx2B+SfInotQQnEFGtUXl0kutjqs6AEY0jWvkbp
	8BU6ObSfu0+jE45A/ynwt1Kw+N1HkUDaleCeQn16XaFYRShi6mjfA4TXA/JjeoPfHsH99+h0wta
	yiFSyegQeJwAyUDa84bdtoMXVg0FXT73fzqQKiQqdr0fIs242o8uVMP2NsX3VowMW8F3Ff4txxN
	MB+Eli6Yj8MA7EP4Eht3W6Nw/sOz9fE=
X-Received: by 2002:a17:90b:55ce:b0:3ac:9669:846b with SMTP id 98e67ed59e1d1-3b96f55ada2mr5300220a91.9.1797612171924;
        Fri, 18 Dec 2026 08:42:51 -0800 (PST)
X-Received: by 2002:a17:90b:55ce:b0:3ac:9669:846b with SMTP id
 98e67ed59e1d1-3b96f55ada2mr5300187a91.9.1797612171344; Fri, 18 Dec 2026
 08:42:51 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ayLeVEx03Kp3adBG@kernel.org>
In-Reply-To: <ayLeVEx03Kp3adBG@kernel.org>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Fri, 18 Dec 2026 17:42:38 +0100
X-Gm-Features: Aa3M54omvLqbct12Iv6ysQzQF_kXT0QgPb5FPpidlvLtCwovhmiW_5s49jk8R3k
Message-ID: <CABgObfa-9nxdcbA+JqnY3e2dmv3_f_DPAc57eeqU9YPhqGRknA@mail.gmail.com>
Subject: Re: [GIT PULL] KVM/arm64 updates for 7.5
To: Oliver Upton <oupton@kernel.org>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Marc Zyngier <maz@kernel.org>, 
	Claudio Imbrenda <imbrenda@linux.ibm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 7:54=E2=80=AFPM Oliver Upton <oupton@kernel.org> wr=
ote:
>
> Hi Paolo,
>
> Here's the bulk of the KVM/arm64 changes for 7.5. Well, if you could call
> it that. The deluge of fixes continues which mixed poorly with bandwidth
> limitations, leading to this release being quite thin.
>
> The biggest update we have here is the sysreg infrastructure is now share=
d
> with S390. Included here is the arm64 patch prefix which is on a topic
> branch appearing in both ours and the KVM/s390 pull [1]. Besides that, we=
've
> picked a bunch of new architectural features for protected VMs and variou=
s
> minor fixes and improvements throughout the shop.
>
> I do not see the fix volume decreasing, so please anticipate several pull
> requests coming your way this release cycle. Also, I notice you haven't
> pulled Marc's final batch of fixes yet [2]. Ideally that goes into 7.4,
> if you want me to pull the fixes and re-tag then please let me know.

Pulled, thanks. There was a conflict, which was easy to solve, with
commit fb92b5981ae3 ("KVM: arm64: Fix THP block mapping when the PMD
level is folded", 2026-11-23).

Paolo
