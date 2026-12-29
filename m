Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798532243;
	b=qMgZpXlBmKRIMDgAhOOxrXr8XCEunL778/AFLZqJYdd3m7owu2EqPPCB1V9yZ3rw6XLT
	 8FBg2lbfuSfoE3o1GqwA6sNuu5XrpcuuDlrE7urcxLta4Bsp7wUphfW9leJMYkRB9Dit9
	 xzLuXlCM4kG3lBGDwWS/nznutMlEq5X8jwojA6yW230fhWx8pYOpPYc3FsGE4lDGjvBi5
	 4jV4nBGAG1bZ/u52yqFDcIVFc32FZSnqzfOuQsREunJVigFyn4lcFZSi7VX2zGwkc7mRp
	 07JJQX6eM/weK/sA7Ra6wYbhiteCy6pVbnpSLjCHk+215h2aZn1MWcuCY66fPo3Xe/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798532243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R6Iy5TIz8+mBxwPQIHWCU3kmkNDwBwKpZMXQNoC88zc=;
	b=AIyCsuXbMZQYCZh40eHmkTIU72Sk40xk8dJwZjcrJTgSm2A0/RifFy7ai4yw7T53s2xh
	 gawmZ3YbgJZnTxNIBNTI1m7GE+I3Pm6T3/UUfGYON6qxOwLc72qOK02gWvFeTYE5byP6B
	 5LxLDlmPSVWR8dq/n1h2R4EqUH196PlTFdbnPsKeSLicl/qu0CHz9Yrgn/DW909pV0e61
	 9eO2xKylIHx5bIx8aop2f0pmjXKivsrjDBG2ZmBuCr1of7Dxt+lNf6BTS1l9EIvfC7lVW
	 quo5QQY8RWfcLR3DMffts/hYqyQ5IygvnsmAR4d5x2Zh/ObpE6Xo3Dnkngd9RVVEycw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rMnV+gFs;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC645606A31F
	for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 08:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC645606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rMnV+gFs
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38adaf3b69aso6407622eec.0
        for <kvm@vger.kernel.org>; Tue, 29 Dec 2026 00:17:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798532242; x=1799137042; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R6Iy5TIz8+mBxwPQIHWCU3kmkNDwBwKpZMXQNoC88zc=;
        b=rMnV+gFsfV16blsJlUPYjRyjI3y23y2LBX1sBc0wpApij7g1Ch/jnoNQvH7dqRkApo
         1NK2xnU70eaqOSVMjjdyEu4Yiek8/9a2tRAbWDYarW/WAxRM/Dd8BRXqSIbQ+zCML8iP
         0gm6Cehnzbo3f0pkq2Ff1CB+8kAU5gbOX/XtM0z5/LMv5Zv3H1+9DZn7XnS6cCuLE3vy
         hK+d5CG/dROvf1augxY9HaBhSBrt2lyVbIpb3hYe7wnmd4TVurCjS5dlwsco2aZgXEvo
         7e76LbbJfN8N33uncTaidvzbiKsYQeti2NuZwAeWX43nzOd9zp14yNHo3zPKYzZf+64b
         foMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798532242; x=1799137042;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R6Iy5TIz8+mBxwPQIHWCU3kmkNDwBwKpZMXQNoC88zc=;
        b=iKTii6DDgV8Yrs3S09//MB8N6M3fp0gb35aGdtQmgMwjP30sZ1DIagq6QYzn1y2b1K
         wZ5hCmh8fR8DObkPRfdTHTMK/CiMu1J1SqgHJcRZ97BW4KBkBM1mo2KE/X96r+9RTpEj
         d0vANR9lt/r0VTiMa9VGRgr3Z0R1MPz/Gg/dRpazZknJ0/zVd6buQd9RG3NTOXgwU8OM
         RXUPvl/TEx0kMFEsO75DIJQlHfjjcNobl1tMH1/t0JFaE2KK3hiwlgRWHfbTKyT+XgN5
         uLny9lD7Ny/eQb9RvtqQMHkYnTzM1KwhCUzJaPXHnmxhNQmHT2C8pVc3yWel7y1+Ux8C
         6qrA==
X-Forwarded-Encrypted: i=1; AL+hErFDwtBAR8KvdIx6upyhJ176/Wl3L0fahRy9a/x3nhvN2/25lctcfyGIi2VBDQR8rQFGqrY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxAx0slnR4XbX0fhDp/AQBMCgAhGb6uJI6nF4IgtcWKDzHvolt
	7RQ8bWLrWk51la6uq31twNbgbK8Czg41mkObgwkbraI3KDTl4ClnXMiN
X-Gm-Gg: AZFdTZeJGRyIij6bcpKYfkqTluDOm0Q6sd+fwBUn5pASjK8/zoEJ77xDtTN95pDKYMY
	DdUUquFv8ZThoZ/nsT7Nz80Xm79FvSBnGkrRVt9h+/kc3yvO2u8WeRVY5DHhnrY/xBjmBkgKCiB
	ei68gbuZTRNpG1xcMuShYh+hieQnJwx/fPkwJmibB4MnwaewoWX8+pkE4L2UZsT2w/vXKaGmhim
	ihpxBsCySwgqy0cPjoGjHHumCFj1bo71sZ0GpaN7sUpScX/u6d/C5U6PQGqaOYY/iEz1y1LMZQB
	sQkfTPoJhVEM5Fzw41M2gaj1BnYOrlq30Pv8LjCrMIvL8es+dmrs73ARt+m7+eozs48Lsx/1sWr
	Ll+dCK/TvFXCNBf4/OGPfDsFp4Q3g5apAzEe66LyzYLt+i2QNeIMBZhSZPQMowUAUUj1ADSMeNX
	WB6TapMbnXtwnE5qqzBVQ/oZe6RKoR5KpQRalhutoMTEQhy+9ukuDMj7GoUJh5Sjuyx7pejTnGo
	9PGGOuBGb+oEtj33F+Yg3HCQzBHp4oqbPdfb7BhntirCoBXFxrqW4Oy3hkTmH/O3B0QWUWHH5Jo
	RN0Xrk07iefc2sg1fgeSYTS3fAvX6b72ozYuvKviJXh+WPb+JQAYtC4FXHqrZb4ByA==
X-Received: by 2002:a05:7300:434b:b0:383:1bfc:f1c0 with SMTP id 5a478bee46e88-38b277f529amr32505603eec.32.1798532241563;
        Tue, 29 Dec 2026 00:17:21 -0800 (PST)
Received: from localhost.localdomain ([156.239.40.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm73208510eec.3.2026.12.29.00.17.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 00:17:21 -0800 (PST)
From: Dailin Guo <dailin.guo.dev@gmail.com>
To: Yihan Yang <yihany5@illinois.edu>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	kvm@vger.kernel.org
Subject: Re: [PATCH] KVM: Flush the pending dirty ring batch when bailing on a signal
Date: Tue, 29 Dec 2026 16:17:12 +0800
Message-ID: <20261229081712.99057-1-dailin.guo.dev@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261224-k262-v1-1-ea98a5ce3d37@illinois.edu>
References: <20261224-k262-v1-1-ea98a5ce3d37@illinois.edu>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Yihan,

I tested this patch in a nested Intel VMX L1 guest (on an Intel Core
i7-8550U KVM L0 host) on top of kvm-x86/next (692aec42b449).

Using a standalone /dev/kvm reproducer with KVM_CAP_DIRTY_LOG_RING
(4096 entries) and 512 4 KiB pages, the guest writes a monotonic pass
counter to every page (tested with stride=1 and stride=65), and the
host verifies guest memory contents on every pass (mem_verify_errors=0
across all runs).  During each reset phase, a helper thread delivers
SIGUSR1 (sa_flags=0) while the main thread loops
ioctl(KVM_RESET_DIRTY_RINGS).

Results across all three Intel MMU/PML modes (L1 QEMU -enable-kvm
-cpu host -smp 4 -m 2G):

- Control (no signals): 0 missed pages on both base and patched in all
  three modes (ept=1/pml=1, ept=1/pml=0, ept=0).

- Base with signals (all three modes permanently lost 512/512 unique
  GFNs):
  * ept=1, pml=1, stride=1:  90 interrupted resets, 468205 missed
    passes (first miss on pass 2 after 13 interrupted resets, dropping
    a 63-GFN batch).
  * ept=1, pml=1, stride=65: 504 interrupted resets, 362570 missed
    passes (first miss on pass 1 after 84 interrupted resets).
  * ept=1, pml=0, stride=1:  55 interrupted resets, 254265 missed
    passes (first miss on pass 2 after 4 interrupted resets).
  * ept=1, pml=0, stride=65: 500 interrupted resets, 248427 missed
    passes (first miss on pass 1 after 33 interrupted resets).
  * ept=0, pml=0, stride=1:  48 interrupted resets, 597372 missed
    passes (first miss on pass 2 after 5 interrupted resets).
  * ept=0, pml=0, stride=65: 497 interrupted resets, 381667 missed
    passes (first miss on pass 1 after 7 interrupted resets).

- Patched with signals (0 missed pages, 0/512 unique missed GFNs,
  555716 interrupted resets total):
  * ept=1, pml=1, stride=1:  240765 interrupted resets, 0 missed.
  * ept=1, pml=1, stride=65: 169947 interrupted resets, 0 missed.
  * ept=1, pml=0, stride=1:  19081 interrupted resets, 0 missed.
  * ept=1, pml=0, stride=65: 62176 interrupted resets, 0 missed.
  * ept=0, pml=0, stride=1:  19142 interrupted resets, 0 missed.
  * ept=0, pml=0, stride=65: 44605 interrupted resets, 0 missed.

Note: as mentioned in the commit message, this test loop retries
KVM_RESET_DIRTY_RINGS until the full harvested count is cleared; the
artificial tight signal rate only exercises the batch-drop window.

On the patched kernel (ept=1, pml=1), upstream KVM selftests
dirty_log_test (including -M dirty-ring) and
dirty_log_perf_test -b 64M -v 2 -i 2 passed.  dmesg was clean across
all runs.

Tool note: the standalone C reproducer harness used above was written
with AI assistance; all kernel builds and nested-VMX hardware runs were
executed directly on the system above.

Tested-by: Dailin Guo <dailin.guo.dev@gmail.com>

Thanks,
Dailin
