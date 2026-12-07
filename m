Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681708;
	b=AxB3DXqC1Qbf1MxuHs919Wytd4pEeonaLvqeCojRqn38a7nBixl+TtIkYpRv1e1SI41j
	 Gp1HWtTWs0kJ8P5XdPzcjvYa33P8pe/VtdqNaIvY2YjE1ZwOwB9XEs2JE50fArdVjMra1
	 /Q2r+ArAi/NRzz8bWz0UzFMAe5G5lftCQ+RsMvWGrR8ix5Z9K/cnQCIAWFMYFwpSrhNOr
	 +39WEi3krxM4izmy8iD4a6/uJii5xEBrUz6y+f9N4q6JDcQNtCGpRnL1KAMHEgLKoCaSn
	 524AGnObPWF/wCpBZznQHB8B0O9D36ki21CCzpKjSN3naOTwZIu/WmzT1wMOMXaBcjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=aPMIlWnLiJbUWrBQH0rt/PA1k67KFmPaAYg5VNncm8E=;
	b=pZXb+RbHpmDp5qAPo2OcspI5ykrQkTy5g5e7k5vo6L+/dg97xV6uYmx/teZuwhjeXWXN
	 wXktgJa/UN1fX7onFfiErM0BNTrNfR8yEUhaEODTGkAS5xqh+n/umvpv7UP8mygGgpPyd
	 lwpQVwC8uGxJqFqbfPLbm3Hxu9KcFD8oKNEU+OPM852vNrjA5UMGyNJ+svAuECqRo7w8r
	 I8MsGepo6f1NeBDkNws/91OGCPFN6kDfqsnzTjuo0AkNqlsOoEzLTc7VxcNpp2RxdOMQd
	 JauHVOHAL77bSfbDvg6H7wZmAaXqdA/PW41a5QbgfOi3cO34mOZvSWzUnx6vupa5lyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="kL9/YPOY";
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40B16606A32D
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 22:15:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40B16606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kL9/YPOY
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f045e399acso38311945ad.2
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 14:15:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681708; x=1797286508; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aPMIlWnLiJbUWrBQH0rt/PA1k67KFmPaAYg5VNncm8E=;
        b=kL9/YPOY/cPRgT/m2RhPmTfA8TjwG7CaoYxZ6VgifAOKAIcqJm3sot7EZ0v8dpu58/
         Le7Y46AaIN2sN9kOfrDoHFZ/uCZQ8Y28P6dVLFP8FiytymA5hZNiXhWtv00xDDHtOEEq
         dZ7QSe2n/Xugqy5fSRAGzRP3Eu+nvHy3eU1upit9df8ICr1Uqe2X5LYjyrc64XKJYa7H
         7CcfxFTyc4ObUfPjzaPDqYYkClfWCSEsFyiWEOcRaQX/ixbg8Xda1mi2PApmnwcArD+Y
         GVlNmcafjr5zWZcsYDv0QxqIfRNFgX3NSdNhdtoCsgzMPDRpzBVRTR9au6YtSmVczevh
         EPiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681708; x=1797286508;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aPMIlWnLiJbUWrBQH0rt/PA1k67KFmPaAYg5VNncm8E=;
        b=vFWEDdDe4IcMUv7Bwo0EoIhWJfrkFZVStj+LOpJG/0yYsiVDlfmgi61ESdxVFmRDKD
         CbTO3orUB2FxfJLFxlb3YxkuRbqJ2mdE6FSXGWppDl2RO9fKjZQQrppdb8EPYebOmi5I
         bqRrZ4B0/WjSWk3s91w8gP63rMR0KMEKynylfEjhhatN8IevxWmsieSsRfrwDotJ9ra+
         peORMbUCI9Fw5kRUtIyObOcx8JqPmc5BElj1UBn6CLXdp/wEb88NnlpSH6KUuVg/0nVX
         yVaB9lIVRV13eINfQmdfUqW+j/KOD6ayxmMpcHWPVDrThoB9tU7DvL6gN149yAxX/F8f
         E8YA==
X-Forwarded-Encrypted: i=1; AL+hErFyxhzfilG0IYJXtBa/1qtGYAee66PVbgL3Woe1mlPd7rHy7Cq4J+H9PkLdbqNKhg+rzi4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEs64/ypSIUwCpriyXZnvEKTK0WZp7kQ94NbhQkxuDdmewtnA3s
	SGHlbjIgSaT+Z6sQBCZEtL3kduHn22ojQuALAF5FjrtyvzbKccLoSkZJXrppIDi3CZAI3m+OdPf
	Gk+TUJA==
X-Received: from plxq15.prod.google.com ([2002:a17:902:dacf:b0:2f1:2f1e:a8b4])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:e842:b0:2f1:950d:f7df
 with SMTP id d9443c01a7336-2f1b9e7087cmr136945255ad.1.1796681707447; Mon, 07
 Dec 2026 14:15:07 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:11 -0800
In-Reply-To: <20261028164728.848-1-thanos.makatos@nutanix.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261028164728.848-1-thanos.makatos@nutanix.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668144822.60765.4957032060421513898.b4-ty@b4>
Subject: Re: [PATCH v3] KVM: optionally post write on ioeventfd write
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Thanos Makatos <thanos.makatos@nutanix.com>
Cc: John Levon <john.levon@nutanix.com>, kvm@vger.kernel.org, pbonzini@redhat.com, 
	dwmw2@infradead.org, stefanha@redhat.com, 
	Mark Cave-Ayland <mark.caveayland@nutanix.com>
Content-Type: text/plain; charset="utf-8"

On Wed, 28 Oct 2026 16:47:30 +0000, Thanos Makatos wrote:
> Add a new flag, KVM_IOEVENTFD_FLAG_POST_WRITE, when assigning an
> ioeventfd that results in the value written by the guest to be copied
> to user-supplied memory instead of being discarded.
> 
> The goal of this new mechanism is to speed up doorbell writes on NVMe
> controllers emulated outside of the VMM. Currently, a doorbell write to
> an NVMe SQ tail doorbell requires returning from ioctl(KVM_RUN) and the
> VMM communicating the event, along with the doorbell value, to the NVMe
> controller emulation task.  With POST_WRITE, the NVMe emulation task is
> directly notified of the doorbell write and can find the doorbell value
> in a known location, without involving VMM.
> 
> [...]

Applied to kvm-x86 generic, chunked across three separate patches.  I massaged
some of the selftest comments along the way.  Thanks!

[1/3] KVM: Extract logic to get a maybe-unaligned ioeventfd value to a macro
      https://github.com/kvm-x86/linux/commit/a23295c68eab
[2/3] KVM: Add support for posting writes to userspace on ioeventfd writes
      https://github.com/kvm-x86/linux/commit/c1962eaba76c
[3/3] KVM: selftests: Add testcases for ioeventfd posted writes
      https://github.com/kvm-x86/linux/commit/31b309f57767

--
https://github.com/kvm-x86/linux/tree/next
