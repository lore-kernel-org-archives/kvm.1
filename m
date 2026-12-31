Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798707836;
	b=KKhcEwJ7TeRJwFUKVDXGKvDVgXnTL5U/PJcP3So7YLq19FvzUbalZL4B99V1QOqmQRoC
	 84E/onCdEQeNHV4ZZ/8rpUW519OClhqDKukWsuVY+Uxsvyfh9v/JKsMICwZTdJnPppXIx
	 lAU9btIsuEozFQpFTut7jtIS83qoVQTguv2lqMZ8/d2ku3h7p2MJME2RWu4ZZvd8QJS3e
	 +vbldLApt+rKd/JnrBsBpQWkAjYRPzq4Q6Uch31jO+76vPnfz52IUu5BqUoz0uaLpD9Tt
	 7+xh6QZERzWLc9GgXHV4MiqVlDmAwLwIrvJLlxDqLIlICuwjTM88u0hlrzlwtivSF5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H8JUwJRMDTIRJnrG65DU/1UHeyL2gPWZo3cDXp4TvLA=;
	b=bz0lV6ojoJEdb0UXxi46MLurl5cZfs0cXwyuVJ2wySU/joRlANRrd43d2afjGoHLTGVB
	 t2ALDnKaSulVfItKbIxjnjT6TVHWGFC2CAhr09ovp59xJr5qlW8ZBveeK3agpRx47Ne1x
	 Op8m38LGR8L5Q5SY/Y2x25fH5dai9PGCXgvB4hgWzx6RjSF/9Ys5Sh3bzn3jvkYYEVGgb
	 amBo3OS2spXHc1Mv4Q/jAPcW93NHkEveytm+3Thy53vt1ZRaWPXneRaQqoMEjLjw48cCj
	 YQMbrjBxAEml05xYntWUN1z5RFD8JGHNnip6MOvuA90VU6nB+ofCwV+JwS4AvOhHYEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=kdXD351f;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 853CE606A684
	for <kvm@vger.kernel.org>; Thu, 31 Dec 2026 09:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 853CE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=kdXD351f
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38aa42d64daso13266459eec.0
        for <kvm@vger.kernel.org>; Thu, 31 Dec 2026 01:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798707834; x=1799312634; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H8JUwJRMDTIRJnrG65DU/1UHeyL2gPWZo3cDXp4TvLA=;
        b=kdXD351fsXkcTh7T+sNlqWX9vbDG1c7GJsuGMrVlViAgpm5P/pm9/4NI+M8BtKnBCO
         5IOw+LgxF+0N23gekuTgEx/MW/QL/6WMsRL3YmJ6UD3PNVld2z6CEZF1DnwfwXbhY1bB
         EB7w6Ejinq1inl5KIb9ZhT/D2VgTHumru9g0fPek2qZs3qqRI8T6baD3zZGd7FmhBz+n
         l7TKtphYriK78cgOj0IKJRIsUUZmLfxUB3m9SbPO9A+oxqmMHH7ZiY36V8zuTsQ5Csth
         XDha4b1GPSF1p54r1hYjkcyKUg5xsTgN2fgea6GMEF6EUYKFHS8dQjpKILHN5OH7dtii
         Dlig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798707835; x=1799312635;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H8JUwJRMDTIRJnrG65DU/1UHeyL2gPWZo3cDXp4TvLA=;
        b=o6GITFdT2uOitMPtdOfwK1JVnWvlwEx6pAGPW+E4rsS+EU/bRLbN4WNSYgjzZMmLo9
         Uy5nArdCaovfDWyHX66ZN3eU3tvDocZzt6t8vXIZwX3tU8uYbpLeMCcDg9v9x9CUy+am
         zrnMEyevHvWw94Y4hOHEhxLfWu++U8q0Rm0vZYF2xy/66zjDvGAWVgfmzdpbjloD3PXn
         6bouBGkQ/1yl/ku0xMuMAr1rdqNpK7CCFhOzXyewOSSsWmpLByUe3hpQbgs9dFAunKNr
         JFk3ztOgbA1lTFAlbzl9jykm9/vMjmJj7+8m3dXIXbKUaIkqGlLNL+AupkRAl0XsJmvI
         NDDw==
X-Forwarded-Encrypted: i=1; AL+hErHy+4wqY1ldrjoxn2lrsLbwRlAPH4xgpSY2VI1ZGIQ0eZNbhKjnR36GAqrP3JW9nft2W/k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBOSsDVS9leZlrZ8GUpa2/te4E+z3mwWOAjuSXuU8uwYzQ6gtO
	+mJRtE2MPIQAGWSug68GBr4BF7FoBCFz//giCopCzBPhV0WiJWKJVivT0bybBgVGPy4=
X-Gm-Gg: AZFdTZdnbPjaHvK2AYNv/f0KESTr43mYveaGfM+rAlRpz6ZUCTsTIDwayNnBXM+E9E5
	Xi95NJ/E2RVJvTTtL/70ZTW21J9OlK1IMK4R3qRyYeaz+sZiKLSQ6TuRMFuHeCR1+9VHIo8xzal
	SUoGpu4ZRa0z2J/5zSScR8RTj/KV977hKFhFwKsB4feO09H1+/6l8tjPyo+X1D1N8tcPIi+OAhe
	LHE0QR0uzBBj0uWXTOTh/rRW189yPobY3QKHBZO5oDhEqXDzGGuQcnWOAEWblQTFEFD6l+qd541
	sUSm9AQuv72/2uN9ohnB9Hwuahb3BfhMPgzYyp6Ef3ky1calYdHpABBOv5ppXCHt+46iMFAganB
	jI+LkSOpOOONuWxTSyRbShkmWPUhIyqp0LwRXQq0KioGUkEbgy590I0GLKuLSjoPxYMYYBv9u80
	cLi0pSDbCysv4fS5qF+RFA4dI8CLbUV1yvphe8/iDllnfvoC7L9jKVDzdts23LZo5SXDXjddlel
	oL3KlMz0kb4K44vKAUeuwAmVmlNtNborJ2iKbQ8GDqHXjW31YFOFob1KqgC2gu5TCsvaLhGJEes
	/5yEkmsdNr7CCk1WgcU6eTGv1IboQKN8h2WIUrVFKRxPPGJadEyhsOYv8tIdgkNLrk6IYiJBWoe
	36gJ09CYZDUerwaz5K7y+lwDz48wx
X-Received: by 2002:a05:7301:e81:b0:38a:7078:1c21 with SMTP id 5a478bee46e88-38b277ea270mr47146461eec.20.1798707834422;
        Thu, 31 Dec 2026 01:03:54 -0800 (PST)
Received: from FJ7FR2JRQ3.bytedance.net ([186.240.245.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm59774771eec.9.2026.12.31.01.03.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 01:03:54 -0800 (PST)
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
To: anup@brainfault.org
Cc: Atish Patra <atish.patra@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] RISC-V: KVM: Fix overflow reporting in PMU snapshots
Date: Thu, 31 Dec 2026 17:03:47 +0800
Message-ID: <20261231090346.89328-2-zhangzhanpeng.jasper@bytedance.com>
X-Mailer: git-send-email 2.50.1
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

COUNTER_STOP only sets snapshot bits for counters that overflowed.
If counter 3 overflows in one interval and only counter 4 overflows
in the next, the second snapshot reports both. With RESET, KVM
clears the snapshot bit even if the counter just overflowed.

Copy each counter's live overflow bit when saving its value. Use
BIT_ULL() so clearing a bit preserves the upper half of the 64-bit
mask on RV32. On RESET, clear the live bit and leave the snapshot
intact.

Fixes: 16b0bde9a37c ("RISC-V: KVM: Add perf sampling support for guests")
Signed-off-by: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
---
 arch/riscv/kvm/vcpu_pmu.c | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/arch/riscv/kvm/vcpu_pmu.c b/arch/riscv/kvm/vcpu_pmu.c
index ea78861909..db4177939d 100644
--- a/arch/riscv/kvm/vcpu_pmu.c
+++ b/arch/riscv/kvm/vcpu_pmu.c
@@ -715,7 +715,9 @@ int kvm_riscv_vcpu_pmu_ctr_stop(struct kvm_vcpu *vcpu, unsigned long ctr_base,
 			 * which indicates the absolute counter index.
 			 */
 			if (test_bit(pmc_index, kvpmu->pmc_overflown))
-				kvpmu->sdata->ctr_overflow_mask |= BIT(i);
+				kvpmu->sdata->ctr_overflow_mask |= BIT_ULL(i);
+			else
+				kvpmu->sdata->ctr_overflow_mask &= ~BIT_ULL(i);
 			kvpmu->sdata->ctr_values[i] = pmc->counter_val;
 			shmem_needs_update = true;
 		}
@@ -724,14 +726,6 @@ int kvm_riscv_vcpu_pmu_ctr_stop(struct kvm_vcpu *vcpu, unsigned long ctr_base,
 			pmc->event_idx = SBI_PMU_EVENT_IDX_INVALID;
 			clear_bit(pmc_index, kvpmu->pmc_in_use);
 			clear_bit(pmc_index, kvpmu->pmc_overflown);
-			if (snap_flag_set) {
-				/*
-				 * Only clear the given counter as the caller is responsible to
-				 * validate both the overflow mask and configured counters.
-				 */
-				kvpmu->sdata->ctr_overflow_mask &= ~BIT(i);
-				shmem_needs_update = true;
-			}
 		}
 	}
 

base-commit: 113be58dcf981c1f50232eb808b242d2bd96bc50
