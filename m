Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634286;
	b=ehszwJkhRPmrRxaqsCBZZAVNQTG78CzKtWMVWEkkqzrf1mlaGaO+l/etVE6fAwTRuJ+f
	 hzi77A6phbp/s4pTu8JGGUfBjALfzJPA9HdRjnF5sC89KKXnlTfR+K4jbmNEbXnoTNbta
	 V8gChr6CozSqK4yoc5E+06BfGu1ibWt/IPCQ7fNdtgbS11Hhoo5n8ohYT1cff8MhqQmqQ
	 oZiSJfB/bumupnuTg4mMJmgXNOo8xVR9wXZn8jNAp5XRIU2W6N2hZo2PRq89hE+EnhdxT
	 tueMA6hhuTv/9YGm06NkLovJ34qn2wrSHXRYJVRck02sowzPRgvglhaaojrJ1717J+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=S/zG76SPYO2Fx6URlUVPTabPS2hAboSAnv6EBRpLM1s=;
	b=L0FTiviOUPplEKLOU9ZGDjzEayC0EI0JpEO0HAUcGnJXn+QXA+0CwEsM9OizEi3nIVIw
	 xgcCPEJ4cPLSoJKvmVINLlX7uo/vp51UutaFnj8KzIaX2ACIdeVMnpnXtLjAuyYEO8qu2
	 BHiPGviDH1jtsEMDqtuAmOInm3EULeu5SxiOrNBrdQmXydbQj8NR3MyrUU+HbzwieK8GB
	 IOMiw8dXR2FByQ6Rt+tUPlZm5+FYyHTpNaNgBlkD+45yvJiiDqEAQOnWXPl84sKZhtB57
	 2tEVcqTsOi8SBRSb3ttmb7QfZ2jHhF5TuGOvfUUWb7GeQGxeh5tjb6QX1SwCTPwGz8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uBCF6rve;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE18D606A689
	for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 12:38:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE18D606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uBCF6rve
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f738ca2c22so42919565ad.2
        for <kvm@vger.kernel.org>; Wed, 30 Dec 2026 04:38:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798634285; x=1799239085; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S/zG76SPYO2Fx6URlUVPTabPS2hAboSAnv6EBRpLM1s=;
        b=uBCF6rvegizF+JYMM3NWpTjiD3iWOKzoi9usolpcLuW14qoVQrbmDi1YIpEZpcT4Yb
         5n8lPEBSf5JsB6+68mW8AP2t1ect53bN64PrJxArYlI/HDs+Jze+lewehJL72hljiI0L
         RjLn0/pMdf1wGW0DApkkTDnEqlQOhHdTEtufBY22tMI3cPATER4X4vhGQsyqtiI/3xoZ
         uVIXJJGHbd23NrdRPEJpeORa+sIArpUU1yirZZU4oEkGiraJoVxFFww5tp1Al3oYxM/z
         9tA9c341N790/7K4D1r1gyUiBDkjWz2rERV1gT2PELdCwSwfeznJNPtH5Fn5IWJEXywn
         I0pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634285; x=1799239085;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S/zG76SPYO2Fx6URlUVPTabPS2hAboSAnv6EBRpLM1s=;
        b=Un7qLxLXrH++T83240h/WmvLrPWPQbo3wuY9w01CTpAFhPIEO1QEDxJbk9wY4cxEeH
         Ixt9VR3L8i7jpOWiVf90ZSEhax9NYe64dxZtE3hM6u4mK7772FcHpUKKDgsn9HxdCeCj
         bTN0TuJ7SMHARsxJFnSGXW0WOVMyKQp98vOyqx0Ka2MuM1tgB1/JjtJW7OeZfqrlNGum
         2jNYY6nv+nqR1INevV1bOPG3bF2hVJFcq2ko6B2YhiUmXQA4Q3teAv6z+0Ua6zKWHQ9n
         t0ZdNavNPhNibDx3e7FFEXeTq5SxiynbYzaix6bZmqF0YQCrYce7IRrYHAEW5FL/F4gE
         E1gg==
X-Gm-Message-State: AB4q+uGvt51dNmo8jsYnl+SPUUNmYLJaJr4d5YLSbSvn6Bv8SvV3Q3+Q
	ATjuKlMTa1K8wH0mw2gJ1bEuJaSkCXyJ6kTKIhwcbfSEG6jj4+MdKn8z2bsBRpmw
X-Gm-Gg: AZFdTZePptWfdjJvbCt1U/O088+6pIuF+Qa5JNBXbeVQN/Ntrj0p8QIPnoMeTpWkU43
	2+NogDBIC4fd4qN2PTIQEr/lOFVbQ80Tx3e5jstU4qoKILvepM7ILEjIbzv29+jAn0w3TRh/UYd
	+VXpVn5lP4VfLt5pCCE6Ub0OE8tXITbl1aevEeC99GjhaUMJKHG/JfLIf2CcQuI01aelg7S+D3X
	eJm5Ksv06xT0miQ10Kb4gwzPB5jPacF1JPf73Z1qK4OjAOofTAK/+wARUwG0I7ZfgO5kVaV0zg5
	liX7UGrT7UPZuWUfjlCxmjqN5e5OHdbwoedse8d8FrLS3/3ZE5Ct7NHEeHHlXLSsEoj49v6+zoE
	d5x25PtX48kpAdjYBeJlbv4KN2OsdDYYSrdn1qRkuSTQJW8H9bsT+6/2cM6VCOo4tO+iRepZe/n
	rQlmNf7eOGDIsLo2CXuY0IhiSH5hdwKkXrCHqlRz5qiox2niHvd/0g9ehR7WALECCJzXIIc8lbT
	R8OZW8CXWrRKEp5jxNJDe+ak8+47neA9GgOj5l96nCqKQ2F6IyWlcP+YfRWCWIKeMA6Ls3AymLY
	oM3zXXNMgaMVHdilF8WVKYMVAHehNCCkwLEXKv1sFncNLfq13FGcrbkivcZu9AubkoIpcfME3Mg
	dpUAIXHpXltRWVaSq
X-Received: by 2002:a17:902:f651:b0:2f7:6f39:8eaf with SMTP id d9443c01a7336-2f7722fde78mr200887355ad.34.1798634285065;
        Wed, 30 Dec 2026 04:38:05 -0800 (PST)
Received: from FLYINGPENG-MC2.tencent.com ([43.132.141.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7ced1ae2esm111970425ad.6.2026.12.30.04.38.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 04:38:04 -0800 (PST)
From: Peng Hao <flyingpenghao@gmail.com>
X-Google-Original-From: Peng Hao <flyingpeng@tencent.com>
To: pbonzini@redhat.com,
	seanjc@google.com
Cc: kvm@vger.kernel.org
Subject: [PATCH 2/3] KVM: x86/mmu: Use the macro parameter in for_each_rmap_spte_lockless()
Date: Wed, 30 Dec 2026 20:37:58 +0800
Message-ID: <20261230123759.18158-2-flyingpeng@tencent.com>
X-Mailer: git-send-email 2.47.0
In-Reply-To: <20261230123759.18158-1-flyingpeng@tencent.com>
References: <20261230123759.18158-1-flyingpeng@tencent.com>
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

for_each_rmap_spte_lockless() passes "sptep" instead of its _sptep_
parameter to mmu_spte_get_lockless().  It only works because the sole
caller, kvm_rmap_age_gfn_range(), happens to name its variable "sptep".
Any other name would fail to build, or silently read an unrelated outer
variable.

No functional change intended.

Fixes: bb6c7749ccee ("KVM: x86/mmu: Add support for lockless walks of rmap SPTEs")
Signed-off-by: Peng Hao <flyingpeng@tencent.com>
---
 arch/x86/kvm/mmu/mmu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index 2484b0ebafdd..51573219cba2 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -1344,7 +1344,7 @@ static u64 *rmap_get_next(struct rmap_iterator *iter)
 #define for_each_rmap_spte_lockless(_rmap_val_, _iter_, _sptep_, _spte_)	\
 	for (_sptep_ = __rmap_get_first(_rmap_val_, _iter_);			\
 	     _sptep_; _sptep_ = rmap_get_next(_iter_))				\
-		if (is_shadow_present_pte(_spte_ = mmu_spte_get_lockless(sptep)))
+		if (is_shadow_present_pte(_spte_ = mmu_spte_get_lockless(_sptep_)))
 
 static void drop_spte(struct kvm *kvm, u64 *sptep)
 {
-- 
2.43.7

