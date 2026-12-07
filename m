Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681577;
	b=I541KKn1L/NSCYO1bTwRWL9Cz/y/7J6ZHokYzRz/I3p8wlSR4D9e8H/QgIeYFpZ1vfEa
	 4XDsLW+kVpqp35xkfb28vEM81owCQaWgl+v8fA9MKRp2pHQzIfL8pehkSRzns2O+m95Qk
	 7P+h2YY3rYaTulDgyoGvIXdlsrWmi5lAMaq5nabdW8R0W1c2DuEUQS1T4Tkr7vqem1A6x
	 4lKIkSMndm9Dwnzq+I+mE8Wuctp89E2Ik8HAwIne93TmSp7lCYy6Qupy90Y5XUGhZd2fF
	 Hlk9KWsKNBADFUiRIjmCUgvkhFdbT7N7IVqLg9L7ptcFt4V7cSDh/Gx7E3YGbslOY3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=kvyie5oORApyBGaqN+9dxuM7GTU4ZnK/wFcrglEusl8=;
	b=h/IGXzxPCyt7u1eyOya9XZYkm3V0xcfPnhB+HhIzpg7Ay7nYsdNAC69rZR27FiyDp9dj
	 kl0Jyp1MsBtsu8px1l0rHPvga+b5BRgxjMgNVX2RdjS5JzWXB4vnypWDprTU7Xc2u0iBX
	 O5XgF8cDxyMpbAgkH+hfNDS/yK3JT2hKwaaC5Ks1cW/O9LLN4donS24vyoPtnc8o9rThC
	 0cv3S2iiHHY9Od59OKV+0ql9zmqBfcuzI2oOQlYbGVY6vdHIX20IXhh2ci8XSBn+w/PRS
	 xXYyv9pTwTAo/FoBnq8Jiu5G7B1xyhScrtegbUKBPI0RwNm8psVrrGHYBeafSL2Oucw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OK+ySpWE;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D04B606A333
	for <kvm@vger.kernel.org>; Mon,  7 Dec 2026 22:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D04B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OK+ySpWE
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0578f1d51so54121265ad.3
        for <kvm@vger.kernel.org>; Mon, 07 Dec 2026 14:12:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681577; x=1797286377; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kvyie5oORApyBGaqN+9dxuM7GTU4ZnK/wFcrglEusl8=;
        b=OK+ySpWEgE5S/wZ+SNYK1yj0lc6mpHTYZ6Z5+0DcAu4A03EKOjSgqmjoSVaD4pc4pH
         ypOcbhFYBK/jFcE7OwBuaw81uJiph1WFjypA97bjv9+x5RIPozTFwal0jCNh3OR9VQFv
         RzLkZ7MKrIdbBMmy/nfIPDucEU1164hC0bUru8azy2kNqTo6d3qG9HCjW3nEJYkHFNl8
         KeqUiJY9xpqONOgUkWFk2aOc7oevnvDMD7Z9ZsqYO012LeAuEmEyaD6ava7aOkiyTW9n
         5XRFUNS0WgYLZwuss81Po2NodQWtoGxfkzWawEiGW8epbuK0aRsOjH387sm7jzFYcxav
         VjmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681577; x=1797286377;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kvyie5oORApyBGaqN+9dxuM7GTU4ZnK/wFcrglEusl8=;
        b=b0tMpygLaT686IVbX+K3M7/vYVBfiv6adg1TQoVrogA7KEhiPl1E9lDe37P02MQLqH
         RhJSUwjnFainWX66MIBX3MFI3erXW/3gJPF03OxIC4el7SjXtGtIZ/+iYlciv1mRBRYR
         ifyh8uKy74NqWKINwoErnBEzOqiaEmO54zwyFEgYhjuIJpjvyq7aTkeQUJLfojQ73xoZ
         Ugiu6xHCnOW93Nt8UbcfHl5TMHHwGh6BAmxGNNSlpq1TQFrO1+XeHGQ4cYet5sj7ZL4c
         /QF54ePiy2eFI8B6U828f16/G/rT9O+ml2dad7M4sfv4D2JXi2Rr6s+AD/O99GTZbHTF
         iT5w==
X-Forwarded-Encrypted: i=1; AL+hErH19bMZxwNFsmnnjaucFq1VNoE2IH5rzVz8zSrtdIfeEcmZMqHS3exy3aYBKMgHMqpyLaY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHQEuH3JQm54Pz0VDX1SiK9tPLw4wDTWOaaSown1OroVl8JP5c
	RQKfIZ8uq+JiEwX9lOm1h5E995B3xASDV7Bm7Nqueod2ylkRfX0/qxlca6haJ7/ThmnfgOaciJq
	eCKos1Q==
X-Received: from pjbfh17.prod.google.com ([2002:a17:90b:351:b0:3b3:e9f1:8371])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4ac5:b0:3ac:4e18:2390
 with SMTP id 98e67ed59e1d1-3b5e05543cbmr11343433a91.7.1796681576445; Mon, 07
 Dec 2026 14:12:56 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:03 -0800
In-Reply-To: <20261117212913.3634487-1-jthoughton@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261117212913.3634487-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668130526.59393.141410452046689617.b4-ty@b4>
Subject: Re: [PATCH 0/4] KVM: Don't let dirty ring resets pass dirty_index
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	James Houghton <jthoughton@google.com>
Cc: Peter Xu <peterx@redhat.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzbot+55eaa971f4924b62c9a5@syzkaller.appspotmail.com
Content-Type: text/plain; charset="utf-8"

On Tue, 17 Nov 2026 21:29:09 +0000, James Houghton wrote:
> Fix a userspace-triggerable WARN in kvm_dirty_ring_push() reported by
> syzbot [1], and tidy up the memory ordering and annotations around the
> dirty ring indices while in the area.
> 
> Patch 1 is the fix. The dirty ring is mapped writable into userspace, so
> userspace can set KVM_DIRTY_GFN_F_RESET on entries that KVM never pushed.
> KVM_RESET_DIRTY_RINGS then advances reset_index past dirty_index, the u32
> math in kvm_dirty_ring_used() underflows, and the next push hits
> WARN_ON_ONCE(kvm_dirty_ring_full(ring)). Stop resetting entries once
> reset_index catches up to dirty_index, and bump dirty_index before
> publishing the DIRTY flag, so that a VMM that reaps the ring while the
> vCPU is running never has a legitimately harvested entry skipped.
> 
> [...]

Applied to kvm-x86 generic, thanks!

[1/4] KVM: Don't reset dirty ring entries that KVM hasn't pushed
      https://github.com/kvm-x86/linux/commit/2f64289f7ced
[2/4] KVM: Use smp_store_release() to mark dirty ring entries as dirtied
      https://github.com/kvm-x86/linux/commit/9ccf377f2b86
[3/4] KVM: Annotate concurrent accesses to dirty ring indices
      https://github.com/kvm-x86/linux/commit/9c4f62c70ba0
[4/4] KVM: selftests: Verify KVM doesn't reset unused dirty ring entries
      https://github.com/kvm-x86/linux/commit/323fd2d41b9e

--
https://github.com/kvm-x86/linux/tree/next
