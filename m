Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595718;
	b=3gv3g0w8ewHLifMGNQtJ0YyQ9KpvtCL8ucwnQSQFlaWtRWnCmX6SQArGP7mh6xdM/9Nc
	 TYI4fRdYlPxbws5C+vpjK/dNVtcEOBa78qx8c/hhfCdr5A3H0LYV/k9JSGvf3jWpmbF2l
	 8GEk3fMu5d1p30FaO/E79D/VlCEFxLn7ZadUzL7qojbpi3V9RsZdks7p38tN6/DiyDfjz
	 IESZ+iWby9lwxIi4avFrQvFnsgI3OPuiD9K12V+GFtA8AfbpVridEuh27d9mQC0WWLflr
	 OVBoHPMrWYDbU/nZAcHH6csWp7tAru7A2GFrZH8+SkXzrxk8Wwg6FPQIF47HSLwqIig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595718;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=MIyQhTEz7pWjB3ppdUzKVJD+IJ/oXytHouGmD806Udc=;
	b=FPIITguv/ZEm96xEMEtLpTdNt90s6wTgIWAEaDl6Ce+E3xoN4SZbKkB1QXfDipz0GPWz
	 lmDu244huKtD1gXkf597DbvRAT0De9rViW0L4SHZsCM8fs/LrvuDyKqevxFPfL//2WHOG
	 hMzh4XT6/VKcS4UchsNK+VVCMnwLVisCZwrROAwkxpuVfqks8cUroTtZgQjZDcnoJKGKU
	 kEwKW+GWRBT0egWwRi/Ha/3S5bCcLmxCoel3oWIkrnUO1xk3IiMDg2uRbuedMpOFfBmbt
	 QDjEefNkF6/G5JTkcfNXCLOdJVggHjkUIcyYkA2PG09fMs6WPVdjnS5d7eeNQAJ4z+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=reusswig.codes;
	spf=pass smtp.mailfrom=reusswig.codes;
	dkim=pass header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=XPGpO5wF;
	arc=none smtp.remote-ip=79.135.106.113
Received: from mail-106113.protonmail.ch (mail-106113.protonmail.ch [79.135.106.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 421BB606A688;
	Sun,  6 Dec 2026 22:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 421BB606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=reusswig.codes
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=reusswig.codes header.i=@reusswig.codes header.a=rsa-sha256 header.s=protonmail3 header.b=XPGpO5wF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=reusswig.codes;
	s=protonmail3; t=1796595716; x=1796854916;
	bh=MIyQhTEz7pWjB3ppdUzKVJD+IJ/oXytHouGmD806Udc=;
	h=From:Date:Subject:Message-Id:References:In-Reply-To:To:Cc:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=XPGpO5wFndSch1pNnPUHFRESgwHAKxDzChg+doWpxc6H23voRtb4MUOXU5or1ClZ9
	 WnTHmV6lPr7+ElsFb2aOusESJRanFjwqTGE8NK/IhDXlVXvZVMQDa09gOkkYct1aC4
	 IjIqayU6dbQ9C1c1flUeNOQb2ZWsB63BLXjxQJuNWx56ep+Np++nT7rdOP+PZc5eF7
	 6I4f50zuh2O+tjGFhkk1//1wqmx1aDwglfYn8j4/v+q7pQY6nh94P+CneLXued3AWu
	 6JgNB7vFjlAMiRNk/1ZLUuSutrLmTsp/2bEvy7pKSlHGxB9y2Tn+v5bo0d7ZYKvtZt
	 mTS9FMVerD9eQ==
X-Pm-Submission-Id: 4jjKTS1hjpz2ScP4
From: =?utf-8?q?Dennis_Reu=C3=9Fwig?= <dennis@reusswig.codes>
Date: Sun, 06 Dec 2026 23:21:16 +0100
Subject: [PATCH v2 02/10] KVM: x86/mmu: Move TDP A/D tracking type to SPTE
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
Message-Id: <20261206-nested-sss-v2-2-851d1ce6f418@reusswig.codes>
References: <20261206-nested-sss-v2-0-851d1ce6f418@reusswig.codes>
In-Reply-To: <20261206-nested-sss-v2-0-851d1ce6f418@reusswig.codes>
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
 b=owEBbQKS/ZANAwAIAWBucoRlTGuCAcsmYgBrFd/o/UkmWH7eSZo27DJkq8zqrqV8GJ44h70zT
 +ycDbiJAT+JAjMEAAEIAB0WIQS59eJ1vy/tsv/LkIBgbnKEZUxrggUCaxXf6AAKCRBgbnKEZUxr
 gsT0D/sGwc7mksCc/+VlU4PJZhLjceBTXwW00n3hoQJdo/AbNMxZdIgKs2V/fE8LxSo6IuObXVA
 Byi+7kUFi303wkWF5y1pIMSqFgwZIqwkL+VvFaw/cZXtsQxz8OW7reTmrvo4lgTMLoO7801oy5w
 hGq8dpDqGnhBdrka7UlcdoOULXyvnwracsfMqMOM4VGT58GDo39jWe7gQvRAY6MLoVhMwIHJ3O1
 WbMHAhXkeKTja9RGs2Lt5tdwwVtKScb+2ddU805MKOUhOYBK72IBonine/QxVurRAOGUhou419b
 wgm+5vRhWyWQnOBYeiBSLKGEvsphv2tY67KgYb24//aI1LjtYLdjS0gj7JF5CGkOpbyWw5nWgJN
 znQbpNVP5paKQvTT5WY5DUefe6xxTFjFljtEvslm0A1prP7wOyRxIY4xz/UaNETFyMfkbWhidCq
 wih22QR03LZoPQQnXAlQlAlRE4WPBeaYqseM0CR+6wF9jOG3xCiLugAvuLgKe1a9yiZjPwLgc5Q
 RLTaibUCY8zVoPowRYJ/3pBaS9kg7nKe+bhaRelLHF+SSaE/y3La5AIIKAlsCnpakP0kMc3e4wM
 AqqNgxGLj4fpUYQy5AKilxuSgrSrKyG30cY4nP1On3TZ726BNFXZjJcvf8TwHY3rKE9blno0XAY
 qkVOXxBYNwhdufw==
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

