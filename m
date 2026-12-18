Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797623907;
	b=CV1LoeWX2QSPPJkDBE7Eg71nfrmARQjebCamVYs1lTz3BVImsXcgprMNABGZPhhJDu34
	 DlwL1PPD0VjkSaWCrGzGBt2+JNORzLGlLTqSBjosCoB0Ktw7POl1G2E86cgBx+NV3aZ6a
	 YBovG7M6auD0iEBTxSJG2f6lfTBxR80JK33ugosscSo4DkAQbNh6M6Y60ja4WUve7Reti
	 WjmRkn9Ha2XEWS3AW6OCn5/keT0/HyB3d8n8V0mxmKEBCJzUU6QAmivXJia9EwNrzUkRh
	 78AujJ7KUUjk9fYRMPQO/81LLE7oezK6BXH0GP2DYJ/SBdVi625IPGwrn0PdqHJW6IA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623907;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=g4fqr/i7LLxpN7sNTrujJf4C9ZC7xaGtk2bm+PFC/ZM=;
	b=5USD8/o9XS7MC4YZfiKZO054PGTBRqth3EGJZWfNT88hMpVnmG1uxVgf9WcrEx0o01kv
	 TATOySahYepBIDldRC+X7mHKDF82TBecIbqiS2XmkXEIsZyxrlVSq40cF76lv3cE+gq0P
	 NuSCCVqtkBDidbEdBU/Dah73xSRKTxap+hBsdu5ZLNrGGXugr632Vm+RvfyC0Hm/LIOhN
	 oiTAHHi8nVJfBw3azfwjkkBGvnXVnuZ3k6jh3+0EzKQPnTbkgUcei4GK/shzeNoa+IuI+
	 GBc5+hxBm4easPrwgnURaTrBWlOHUyFr5PpkgrFaZN0TYhKt9wdito1bvrObjh5t0dQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HLid5YsI;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qzW0q7Lm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83EB8606A32D
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 19:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83EB8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HLid5YsI;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qzW0q7Lm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797623905;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=g4fqr/i7LLxpN7sNTrujJf4C9ZC7xaGtk2bm+PFC/ZM=;
	b=HLid5YsIzMQKm4R4//jX7DIBTudGItblamBQqABnwj13CsGx/RX/6j+SbFvNJB8wLTK+Z2
	WCknE1eSN+pv2juOY5V+DcvvHGwD7ofGGhWOEKHmDVmCSpVzmNGsEZjw5ttdFipTc9oqLn
	0lLMhXj03wLgFvjQtO8BR6+iMmjmXpg=
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-319-7-cqO2L7PhenjND3T2qQtQ-1; Fri, 18 Dec 2026 19:58:23 +0000
X-MC-Unique: 7-cqO2L7PhenjND3T2qQtQ-1
X-Mimecast-MFC-AGG-ID: 7-cqO2L7PhenjND3T2qQtQ_1797623902
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f20fbb4420so13057015ad.1
        for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 11:58:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797623902; cv=none;
        d=google.com; s=arc-20260327;
        b=Mky3CmB+d4lt9iK6hFAb9eVHdwvDR8O43NWevYB88agEIdcBAlXsZ9wk4sa3TIPThx
         WVPFI9Z+z/5lvjHszcXWefZ3W6I8rM58XSRNEBKVRpnAWROYl9C2iEJSPsidmWQ77/Q0
         EUnwjqnnok9YwxRyw1l+IuFTNa0MrLQHotAgc9F++lsCRlKGxuO6R1a1FOwm61gvnh2b
         sgiP6neZkZ/IOH4gx5l1zWyXaMSZSYDWz9dGBmcdECuw/Cw3jIpvBuMGAd3X4Wal0bW6
         +yMez4AHjBUt5eMP+nTZzvqApn/6Hc6L0l6Gzb34qQtQuIoQOfFpnqyv8pnny4WGoV44
         6EqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=g4fqr/i7LLxpN7sNTrujJf4C9ZC7xaGtk2bm+PFC/ZM=;
        fh=DXszqApmEIKSPltDZsz5APeoKY9fSf8E/05k8m56Hh0=;
        b=D6wEGKVHS/H2C42f+2cCLznTxvSb0meE3ugoBQe0VsCaClxgEUczVYtu+sn21vxulq
         awjIAv8AF2T9IjivyW9DJNtYwTR6OrrqB1dZPwL6hQ5shTIyG+g2EygOzIoublXZ6wWr
         tkAPRRuHsbCy8a6I9MfE8xVXAlb3Zqt4TkKSSS9SndKlx4Uh5qUeLHLbaBNCdbJf4W5d
         dQjE82yfaIOudxhDgWoVSI7wtwmII1Ciyt+4gG1agfhkxJFsTNs8yw/ySePxxpdLVvFp
         rU05RExvLfZadKWaNxANNJd1XuWh+ZnjmnWpipSl4uj6qN7Q8F38wADPMUMO/hKYUw0k
         LO+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797623902; x=1798228702; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g4fqr/i7LLxpN7sNTrujJf4C9ZC7xaGtk2bm+PFC/ZM=;
        b=qzW0q7LmG15G0497cwWm8Pe63pLHzncDsaNoxDuHtpN1KkCA1+F5vnU5rJuOw6UN+B
         8q3xqe9SAx/waKMIDanNfW5KRVFMM621eKj8pmoZ8HceIhWRJRxDovaJHicpvxr8m4Eh
         qh8p1o/JofTB9E6WXQD9PRfx2JQqX2n19QsJx+Kp4CXhtL25+QVQJ8kSHMpvZdJcvc2o
         QPWRw2oaeS3gsm8/SjMAlJ2FeV1VR8mH1sUB15Z7G2QjrDfl/+nYflxCTQgjrvqjC1Bz
         rv0R7wGJw6vNH4ZYod7Ioc0Z4rb36Lt2p0Z18NXZlgcYfVFy4lh83IdGfHX3zzY9i34R
         w66g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623902; x=1798228702;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g4fqr/i7LLxpN7sNTrujJf4C9ZC7xaGtk2bm+PFC/ZM=;
        b=TvSKJm6RxLJAPXUSft6inWQp8ECFTkeMm5S46Dk99WMCpgRE6TsIT58qooYPA+NcjD
         Ak9wbtAlwM0d8Bgx+2K1ExdIQoC8ZeIzz5Qs1UyJp9ukweN5Ym9Dh38jVaFfVVF4ZfcF
         2DJkKj/3D99DsDRvv2bFrauQESWtBMWMjfHKAEiOkqfScsJCA9TQBw8x2ltXchRvBuRT
         v2dbynvrqm9A0p88xU70zO2piynOxEawcqB25gPCAXWQeCZga3i7Ao3KDymCMNVmkWos
         w6QzWZv25yYLuaVBJ2rArdIwPl952szMBaDBSk7twMFq8jt74pOY95rvf9CdeRIyFWcV
         TOmw==
X-Gm-Message-State: AB4q+uF1kF/EqnFMNatIUahbiMDuxrkQqSu7vHDH7wwco4DNrnFgyKnZ
	5J5EVZ4XewpmlGYj40Sr9ZBzg7EeTU6n3kMSqBXMjIaXj0J+kSewg4x993IKyVQ9ElTdhIcpmbe
	QKLWlVwwvd+i8zZ04JTe51MFcRRDSRO/rOfnXFu1ksBhcBGV7dFKCjY8GFL3YWWP9cC/+SSeRd9
	MMs1xQnzJ0H7dtha8dCcvCa4OGUhmf
X-Gm-Gg: AZFdTZcse1X99hzAz7nSMttJzeCyFnaWilZ59zXFx3W3sLAzjt0NKTGCgDUPmhkHXWa
	SoYOKm7kZybiD4hFogRQvWlZaqLOiqPYb1YgbhCQ2SDXUIKfPq6NjflwgbvaGRcYxqLFyIHvhXh
	vnrd+KeT9Tpdmrp2MEItIM2IO+Uu9ZopzO03w5m2A7m3TtAERn721he50o9NfMsyC+HpdVx3/ax
	YlE/VlOYqzS1fz70x/KSMAWUFCbRxb9VHJ+H+MGrzw+8om1KRO7T0KeR0Xb6DLecJ7YbiI07+CL
	D4evrQDyzNCr3t0Up+qjuo12v7prPlU=
X-Received: by 2002:a17:902:e74c:b0:2e5:457d:6c20 with SMTP id d9443c01a7336-2f5808ac169mr6234705ad.23.1797623902192;
        Fri, 18 Dec 2026 11:58:22 -0800 (PST)
X-Received: by 2002:a17:902:e74c:b0:2e5:457d:6c20 with SMTP id
 d9443c01a7336-2f5808ac169mr6234555ad.23.1797623901710; Fri, 18 Dec 2026
 11:58:21 -0800 (PST)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216042525.65520-1-seanjc@google.com>
In-Reply-To: <20261216042525.65520-1-seanjc@google.com>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Fri, 18 Dec 2026 20:58:10 +0100
X-Gm-Features: Aa3M54psHhTI_Ze4R2Jdgmx2YAE04e8hOajgVLPngBIifg5Q3rbd9u4Sx7WzsFI
Message-ID: <CABgObfbOgd3=MtbBFsXv4uhnr-Nv6SU2+nOGzDDEOPp3BOjzzQ@mail.gmail.com>
Subject: Re: [GIT PULL] KVM: x86: Pull requests for 7.5
To: Sean Christopherson <seanjc@google.com>, Maxim Levitsky <mlevitsk@redhat.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:25=E2=80=AFAM Sean Christopherson <seanjc@google.=
com> wrote:
> Nothing too notable this cycle, just lots and lots of fixes.  There are a=
 few
> conflicts, but nothing major.  Details in each pull request.

Pulled all now, thanks.

The only thing that I'd like to have on top is the async page fault
fix; Sashiko reported an ominous-sounding issue on AMD, which is
certainly worth seeing if it can be fixed, but VMX has always done the
same thing. It requires an asynchronous page fault vmexit, tracing
enabled, and a page fault while perf gathers the userspace stack; and
considering it's not 100% a regression, I'd rather do it in the new
year.

There is also Maxim's APICv fix which is -rc material. Again, Sashiko
could not keep its mouth shut about something that sounded bad, but it
can only cause a killable spin in vcpu_block() for
KVM_MP_STATE_INIT_RECEIVED; the VM works correctly, it just doesn't go
to sleep, and the same spin can already happen anyway in other ways.
I'll rebase the series, fix a couple minimal bisection issues, and
send it out; l don't know if next week or when - I'll be out until Jan
6.

Paolo
