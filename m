Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797764650;
	b=EPN/SC//pbWqdy+CoDHmMR3rJJHFsfcRKrD+uYeEfKoxKqJiXUmBe6Yv+XPlaTsSgbbd
	 WUDePXIIyvLFfu0YM4eUC0GeO08PglzLHQoZjZB6FUcipa17Gv7TD29+dzjcTXIc6bxkI
	 iSMe5V4OgBcvONBufddGoYUgM8ANbO9TZsUE7V/NBiR1mUAPNY0JkT32XMINb4qeP775L
	 EqVEzMqYBIbB7W2WxZgD573B8KAcaUoearEqLZ6xVy6LX5QsQ2edWjzUi8CzCe+Yi1n6A
	 o+ldTYHn0n0WlEiP66hK1prGMOgVJBH33h/GUzWUGLxwW2o91nX+m/Bpso7fOWTMzoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764650;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=xLgDmXOIowXBDWg0CdFxes7P7GVrnTUYzR7tUMmCmVo=;
	b=sV0HkpZ0w1HNBvaQSaB1MaC+tjPQKMI9uPyia5yAn3VaQyULs4Jj4nGGeya8iR97WPp1
	 prN2m0p4zuWxQxTTDfTI6Fs/h/mwRUtAx2Uqr7HVowscxyqb24dufumwpvCnbAWted7sR
	 smdxzCwFPf2vXutWLZncIcIUTvkEAb90wwij8M1itJO33Tp6SSsFBI3KL6lXKknOW0t7X
	 CoO35tMIB17RydNE8TWKJR/IF97D4EaR3e6maQEuFcaSpzkWP1MgRMvdcskCxp+/D4ZYh
	 M9oNW/4Yw70QmrpIElbVhu+bRPh7QXP0rbgZqQd6WEoRWeovQ75PzwlvssP3Rf9o/Xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+4v3KcX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FB78606A31A;
	Sun, 20 Dec 2026 11:04:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+4v3KcX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797764650;
	b=dgGPVcoZlVT5a8c/dPPsMp0kPsxrGpppISBk1tarzA1QE6VgvPLjsCj5SdgzGCduTRRL
	 WJ3bFjtEIy+U96zO+p+Bz4gHQOjbciY1bemSdLC3RWM03rXNnwAuV+jTfzainZsY22QHZ
	 Mi09LEs+tA6nWszJMfJt858/4swPAj18Axh+QTQzk/eITFETObXBTCiXPqCZyl/VniFrd
	 XD2OhvbPvftR7qpDbBFkGpuNC39vgCTwoXOiHmBRzURmQGiRFeGYlAzN8RvXv/E4HKji0
	 6A1zsTiLYW4FKh2sCUPtFAdfo/0C+Yr7Uzb1Cep48ZaMqXSds0vcshl8ouH0Z4HMudw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797764650;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=xLgDmXOIowXBDWg0CdFxes7P7GVrnTUYzR7tUMmCmVo=;
	b=AmZ3Az2hyhKY8BTCTGyyT+hZGh9qDvJkOV1UHuF3p382K/9gM0lQJtCaGy6SXALjByOI
	 daUl5dmYWMIVAOBZNAPNfl6iBjZgqigG5pqzHkbla8rwhwxhFoBuWxSF62gia+TQfEn5h
	 3PRwukVkvmeTM3dV+4hihNO01t6u8ulhuCnUpMSQoQEwmb4DSDhy15PHrhwXLtPvOFXxE
	 1VHNthPmPIcN+xOyg+0phF1nv7jtaKUNVhxVO04jpd47UYTtCgvcFtkWQSW/OSievF+0d
	 UVXNS2lTBLSe2gOC/shMcy7gfNBacJmRsC4CBx1tioOaGNDohLWaZRAxKIQXhUfbEww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8EE1A1F000D9;
	Sun, 20 Dec 2026 11:04:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797764650;
	bh=xLgDmXOIowXBDWg0CdFxes7P7GVrnTUYzR7tUMmCmVo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=G+4v3KcXfVg+lUeOs7Ih2Kb+ZRdhIU/Xu4GrS84ErLtdd+dm5uReAzv5Fs3pVDmKb
	 aYK1BolBfPa/lqJEMAzXWW9KI6CgL8g/h6ZPc0XuwAVpJWeMF0vpf48NcOuqbqfu5i
	 eYshicWGiBpk6iHR1cOSll/XyBLY9NFzasQqyGoc3cpprqm7VGI9gEpVPDLUkd2nmF
	 Suu1bTZg2MZ0JiDWGNW0PqHqjtqVNw/Pu5JSBtQOcwViD4hqMUeb8e6zHmJ0NbB9aF
	 v+Et+l67aBOKUcw/PTyXk4zJbYo9xnT42i0GsFUIvob/wPqnhLl8qQhqihmZQ3ZmxT
	 AY6aFHUu9CLXA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1C02055C73;
	Sun, 20 Dec 2026 11:04:09 +0000 (UTC)
From: Ahmed Abdelfattah via B4 Relay <devnull+me.ahmedabdelfattah.dev@kernel.org>
Subject: [PATCH 0/3] KVM: x86: Fix emulated stores of segment selectors to
 memory
Date: Sun, 20 Dec 2026 13:04:06 +0200
Message-Id: <20261220-kvm-emulate-store-sreg-v1-0-60d4c67cf162@ahmedabdelfattah.dev>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQ6CMBCE4Vche3YT2pQefBXjAcqAqwJmtxATw
 rtb9TLJd5h/J4MKjM7VTopNTJa5wJ0qSrd2HsHSF5OvfXTeRX5sE2Nan20GW160rGLkGr5rYh8
 QQqJyfikGef/Cl+vftnZ3pPyt0XF8AD9LQCF6AAAA
X-Change-ID: 20261216-kvm-emulate-store-sreg-0e2b56d4e44c
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>
Cc: Nadav Amit <nadav.amit@gmail.com>, kvm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797764648; l=2391;
 i=me@ahmedabdelfattah.dev; s=20261106; h=from:subject:message-id;
 bh=RPr3AyDpxomiqZnurKJJIK/8ljHKHp4KzxujayxO31g=;
 b=SH08gdYESOgkMg+62hhGp0iYryLRmVEm+aJzaPrXVftx3f5EhuSlZ2dwe6OuM4hJA+RQFi/WA
 YQ+fNsYC9e6Dh0nlq2a+FaFqR7uuBh+rvVBjyvGKtbmX0dJfDbTQ2Zx
X-Developer-Key: i=me@ahmedabdelfattah.dev; a=ed25519;
 pk=DHEHKU4PddrkJ/iYMZpwyyXsFyIQ6ySjTttKLrt9YqI=
X-Endpoint-Received: by B4 Relay for me@ahmedabdelfattah.dev/20261106 with
 auth_id=1438
X-Original-From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Reply-To: me@ahmedabdelfattah.dev

KVM's emulator gets two things wrong when MOV from a segment register,
SLDT or STR stores to memory.  With REX.W, it writes eight bytes instead
of two, overwriting the six bytes after the operand.  For SLDT and STR,
it also reads the destination first, so a two-byte destination at the
end of a page, with the next page not present, gets a #PF that the CPU
doesn't raise.  Patch 1 fixes the store size, patch 2 drops the read,
patch 3 adds a test that compares each emulated instruction with the
CPU's.

A guest gets these instructions emulated when KVM emulates UMIP on an
Intel CPU without it (SLDT, STR), when the destination is MMIO or a
write-protected page, or with the forced emulation prefix.  Found by
inspection.

Tested on an Intel Core i7-7700HQ (Kaby Lake, no APICv, no UMIP), with
the patched kernel running in a KVM guest and the tests running inside
it, i.e. with KVM on nested VMX.  The new test needs
kvm.force_emulation_prefix=1.  Without the series, and with only patch
1, it fails on the SLDT at the end of a page ("Wanted no exception for
OSZ32 SLDT, got 14").  With only patch 2, it fails on the REX.W MOV to
memory ("Wanted 0xffffffffffff0010 for OSZ64 MOV_ES, got 0x10").  It
passes with both.

The x86 KVM selftests, built from kvm-x86/next, and kvm-unit-tests (with
kvm.force_emulation_prefix=1) give the same results with and without the
series.  On this setup, vmx_preemption_timer_test and kvm-unit-tests'
vmx fail intermittently and vmx_vmcs_shadow_test times out, with and
without the series.  Also built with KVM_INTEL=m, KVM_AMD=m and
KVM_WERROR=y, plus KVM_SMM, KVM_XEN and KVM_HYPERV.  Not tested on AMD,
but the emulator is common code.

---
Ahmed Abdelfattah (3):
      KVM: x86: Store 16 bits for MOV/SLDT/STR to memory, even with REX.W
      KVM: x86: Don't read the destination of SLDT and STR
      KVM: selftests: Test emulated MOV from a segment register, SLDT and STR

 arch/x86/kvm/emulate.c                            |   6 +-
 tools/testing/selftests/kvm/Makefile.kvm          |   1 +
 tools/testing/selftests/kvm/x86/store_sreg_test.c | 119 ++++++++++++++++++++++
 3 files changed, 123 insertions(+), 3 deletions(-)
---
base-commit: f03e9a4f0579f53cb258933107a4788bc67c98b5
change-id: 20261216-kvm-emulate-store-sreg-0e2b56d4e44c

Best regards,
--  
Ahmed Abdelfattah <me@ahmedabdelfattah.dev>


