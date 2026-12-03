Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796341790;
	b=jGDh6HKtDl3Y0ptfjcZjHUjumag1VYw0XH9bnm/i0A2bI76Rq8yDhvwOhwwFzwv1CQZI
	 l8Zkuhh6Fcsu6wfz3xHk5JvgBbS3N0/1zjSo4XsK4sm/w25CbDX+w5WpfNUugmABmtxPu
	 nHpJx25d5s1cObS4rraTf3HiZSyq4SCtSynKvS4YzjtGR2xsQ6hcnrymbe3xZDQ9uofy5
	 9N/gg3B8uIyFViKlzES8RcnQ9fFoYJlIzKDyBVicpHM2rq6fSkviUjKrZFawsJXltRuCh
	 AtIEjrUqHShiattg1sXIfaL20FsNsLD/rYQki+Wf+7Zx7d2bdvd0vuPhZ/xPbOIERtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796341790;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=MIyQhTEz7pWjB3ppdUzKVJD+IJ/oXytHouGmD806Udc=;
	b=vmM5F2Y+BTjo2t6NsLLupWsXdVYWrMInsryxuyeuFZojFw/0fZT3Im4DSqfI14beeHL6
	 75L+4aYOL8Eg1DtTGiq0e6BdLQ43iORUuyf5/S2dbfFjrPIyuD8xgq9Dvq+8mif4IQyW3
	 palLuxxX2EhQ2EqaqGKpv6X9w4mqw4BNN7NYs/Y7LFljQ8MFExIxpQoJhs9FDN36qaZvW
	 PPrzTSOQUcPQLTIneNFEyTIOB5Dm35YMQ8aw6k+sdzf6jqTQ4MauK9oGy6eGOjHrdgv4P
	 O2cOCKZbAZfLEWFOZYL1JLnRLoaO83d7o/1DHgxYOX8pFx2Nl6cnrw28yZulGsErN7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=sAqP2ryD;
	arc=none smtp.remote-ip=79.135.106.111
Received: from mail-106111.protonmail.ch (mail-106111.protonmail.ch [79.135.106.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5042D606A684;
	Thu,  3 Dec 2026 23:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5042D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=sAqP2ryD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1796341786; x=1796600986;
	bh=MIyQhTEz7pWjB3ppdUzKVJD+IJ/oXytHouGmD806Udc=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=sAqP2ryD7PuCC0dtY78pPvWTfh50iHwFsX672d/FtmYbAJS7HZ9roVs1RKC4KzPsH
	 WIfQUWWSFmhgPMQTRDybAoDwWu/ZABkF7aqswCLuZheuBxUv/6hx3zVKm9+HK42nKV
	 +xMj0+pFQ6io7Qkl3d1HFzoMfGwAqFrtrcjPtXPm8uaSGZ3/5l3zFk43TU1GDYfKYT
	 Rh+v4bclD9XPQ3coU7HL6sAPggewI8eQkcztb/CrJtXFe/Y6LAMHTeqyK4b3NvRvAU
	 AyWIQjizonmmzap+R6B13IuSGxTI9HGmrJ29pbBcBmidesKJ6+hHX9oy/Vg/WZVxIi
	 9vAYWck2tZXLw==
X-Pm-Submission-Id: 4jgWZG4ntjz2ScNv
From: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Date: Fri, 04 Dec 2026 00:49:15 +0100
Subject: [PATCH 02/10] KVM: x86/mmu: Move TDP A/D tracking type to SPTE
 bits 56-57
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-nested-sss-v1-2-57de06f58b2b@reusswig.codes>
References: <20261204-nested-sss-v1-0-57de06f58b2b@reusswig.codes>
In-Reply-To: <20261204-nested-sss-v1-0-57de06f58b2b@reusswig.codes>
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Jon Kohler <jon@nutanix.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Chao Gao <chao.gao@intel.com>, Maxim Levitsky <mlevitsk@redhat.com>, 
 Vitaly Kuznetsov <vkuznets@redhat.com>, 
 Panayotis Katsaloulis <panayotis@panayotis.com>, 
 =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2818; i=dennis@reusswig.codes;
 h=from:subject:message-id; bh=qoOzO9O5k6a3wGaa1QXsPHvj0Fp4/7VGzHee/mwS4RI=;
 b=owEBbQKS/ZANAwAIAWBucoRlTGuCAcsmYgBrEgAJ3oEbleADW+jlAwpzDegaxlELPgZuAJ0HN
 ucfTBmhtDSJAjMEAAEIAB0WIQS59eJ1vy/tsv/LkIBgbnKEZUxrggUCaxIACQAKCRBgbnKEZUxr
 gvoMD/sEEnHnfxu/b+FgfZ/VbXMlP8rpfleStac1w2GSfi8ajNGykXp8kmiCgx/EXtWCE2Fp9+m
 l95bpM10o3z5K/2lYY1tLML48anzBzM8UgnmZa6e0tPh3oGzSNKELvmeZdi5N/JqdzMScOlrN6h
 gtj9lahTnniXkgP/GFPN/M2SEkMPRD/x1N2H3qILTDAyOESjVwUTFnaNRrhy1PBlRknYFZR327U
 b1ydoKYz2CnSVJpJAVANUdNVGbiykUzn06pQpDYfnZVaXrKnOzUIuAfyb3spMScRYl0k9hDT2Mm
 p/QxJnUfiqq7uRLI7XyqiRXjhljk+H0Uh5xggv1CqaTG9D2aVhSWOvPl6VxBfcg7BULkUfwr6BG
 yzIV2ViIJQwmQaayCuOHw7PM+4r5k3fCqRsKZEcejDUuQTlCXbBGmKuxSJg6cqBL6Er+ejDifXL
 EKV9Oq9Jeq0VNl3JfPb2bTeZ5iflQJESbOPRxoB+KlwJR06mSKazXvVgVpYQIvqpQJHTX4o/dQ0
 MGr5QveGKX7pyeYN+zTcKkEZTerBn2gXbBx5Hx6nxvP/lIUrmnX+LCIMXzFgh31YWEAvuV9JWbP
 XQGhtuafQL2IhsIMDiiKsBKtxKqoCZ7nUTyUbLou916ob0zTxdQJhBiyR8dj/H9mr7C1xZj+Olc
 cJo8V5xgKD0ep7g==
X-Developer-Key: i=dennis@reusswig.codes; a=openpgp;
 fpr=D8E955E3BCD7A0A0DEDE55D1B92D668A3A02E8CA

Bits 60 and 61 of TDP SPTEs hold the type of A/D tracking.  If bit 7 of
the EPTP is set, the CPU uses bit 60 of an EPT leaf as the supervisor
shadow-stack permission (SDM Vol. 3C, 31.3.3.2).  KVM needs to set that
bit in shadow EPT SPTEs to support supervisor shadow-stack control for
nested EPT, so it cannot hold software state.

Move the A/D tracking type to bits 56 and 57, which are unused since
commit be4e45f360a2 ("KVM: x86/mmu: shuffle high bits of SPTEs in
preparation for MBEC").  The CPU ignores bit 56.  Bit 57 is "verify
guest paging" only if the guest-paging verification VM-execution
control is set, which KVM never does; bit 61 was in the same situation
with the sub-page write permission control.  The existing static
asserts against the host-writable, MMU-writable and access-tracking
bits still hold.

No functional change intended.

Signed-off-by: Dennis Reußwig <dennis@reusswig.codes>
---
 arch/x86/kvm/mmu/spte.h | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/arch/x86/kvm/mmu/spte.h b/arch/x86/kvm/mmu/spte.h
index e730717824b3..237a0484367a 100644
--- a/arch/x86/kvm/mmu/spte.h
+++ b/arch/x86/kvm/mmu/spte.h
@@ -22,16 +22,19 @@
  * - bits 52, 54: saved X-R bits for access tracking when EPT does not have A/D
  * - bits 53 (EPT only): host writable
  * - bits 55 (EPT only): MMU-writable
- * - bits 56-59: unused
- * - bits 60-61: type of A/D tracking
+ * - bits 56-57: type of A/D tracking
+ * - bits 58-61: unused; bit 60 is the EPT supervisor shadow-stack page bit
+ *   when EPTP[7] is set, so it must not be used for software state
  * - bits 62 (EPT only): saved XU bit for disabled AD
  */
 
 /*
  * TDP SPTES (more specifically, EPT SPTEs) may not have A/D bits, and may also
  * be restricted to using write-protection (for L2 when CPU dirty logging, i.e.
- * PML, is enabled).  Use bits 60 and 61 to hold the type of A/D tracking that
- * is must be employed for a given TDP SPTE.
+ * PML, is enabled).  Use bits 56 and 57 to hold the type of A/D tracking that
+ * is must be employed for a given TDP SPTE.  Bit 57 is "verify guest paging"
+ * only if the guest-paging verification VM-execution control is set, which
+ * KVM never does.
  *
  * Note, the "enabled" mask must be '0', as bits 62:52 are _reserved_ for PAE
  * paging, including NPT PAE.  This scheme works because legacy shadow paging
@@ -39,7 +42,7 @@
  * TDP with CPU dirty logging (PML).  If NPT ever gains PML-like support, it
  * must be restricted to 64-bit KVM.
  */
-#define SPTE_TDP_AD_SHIFT		60
+#define SPTE_TDP_AD_SHIFT		56
 #define SPTE_TDP_AD_MASK		(3ULL << SPTE_TDP_AD_SHIFT)
 #define SPTE_TDP_AD_ENABLED		(0ULL << SPTE_TDP_AD_SHIFT)
 #define SPTE_TDP_AD_DISABLED		(1ULL << SPTE_TDP_AD_SHIFT)

-- 
2.53.0

