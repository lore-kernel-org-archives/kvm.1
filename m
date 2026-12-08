Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771036;
	b=OFoKgX5N9wLUVkJ8U6QmfkziRX+auRZR45MMnhyTGshUJ/ykRdpruIuFtMJ6etqY0l+B
	 +8y8QYXtpFed8NVPIwpNT4IGRA2oSa5XNnutCsLdl9zUPcglGUm/y7vv+i5vAMOXcfClb
	 6jifitgf8vsy6a0KzuZzjd3sWv8dAeDIctmffvsDEIKR1/JRK6GdgRSHtGgeKCTlEr/L8
	 vBm8BFwUVBQgZubZWfpzkvSyTWZVJOXwkrneZS2lc2hygChHEpsQfHWZJ4t10ELSFzyT5
	 v7drLNATgaXyVWmpE9NjflBFswqbxUGwx/mK4Ks2S7ehDVoxI32lQPz5hdkXqw6Ye+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=5VKivbDM9QSroVrhA783FMl2ezP2PkcI0vHI4lv7MY0=;
	b=Pjwnck4j8rR8eIVYN8rUUHIG55PnPbN+ie6v5iaN/ZmpLN9pUvDp+jIqF/KvJ9h9UJzr
	 ufEJfhf11xDPp4GuIo8wiQpaIVSI87+n3lLi7+3gc4zyjP0MzAaJZNATL48NzuXvO01+Y
	 1hqU4fUsB3tW/Wf66/RO04J5iSjVhKXatQYSCEJUmqk7jJBtwtIUiaZq2tXCj7g1JXYie
	 hD9W0FOGa5pnULBAOecsAExwqHRrXMn7Uff87sLXR0rCBLNEycfxrSOtvak2kLt3zFVFn
	 OjmXKeT9xLxo/ekP8MX1/RLMvtYnyfd9MFq5ItIf2RwqOPQszAn5lPQ06E+kXJVzHoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MJMW5vIV;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C18D606A32F
	for <kvm@vger.kernel.org>; Tue,  8 Dec 2026 23:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C18D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MJMW5vIV
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4e937c5bd4fso207928b6e.2
        for <kvm@vger.kernel.org>; Tue, 08 Dec 2026 15:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796771034; x=1797375834; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5VKivbDM9QSroVrhA783FMl2ezP2PkcI0vHI4lv7MY0=;
        b=MJMW5vIVrgxDQzTUZYUrcDVFfYXEUo5pbSStiYNFynRabt6Eh7Vz25KF7Msp3VY9L0
         w9vkbrVB9Xmp5LbHCZlFVX33KdbdG/aN7grv1Rpt8cwNHH8SWR9Y2RzGsWoWlu9826cK
         BXj/gpLXSM19a147PdHKRBIXUogAWI21SIcUR2QGa08trZ78I+bObjjUPWRj1gHo+i17
         fHydo+3Sj0Mn4x3vfTi2gQ1wKAIoqlz/LuY7EFgYuCVPCZbSE9MTkkKQ9BjVcHWOeki1
         aZYjrEGiOCa6gkKQmPoC0KB2LysrSL7s3j/fHiuCwOITkhPkp9Ln+WHrs36UQ3Fxn5JJ
         urcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771034; x=1797375834;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5VKivbDM9QSroVrhA783FMl2ezP2PkcI0vHI4lv7MY0=;
        b=PC91+gjb3CQg5K8iJ96w42LR4LrTcsqCeFSZMaXBjdRO24AhECaRGcqbW1oA7IGbTJ
         nTLbbCBO8TK9fGqWOKZXJgkP8uQn6qliF0GzDLTlBjCa3ZgkH3g760JXdppoqGDVF3qP
         3qAQZiyZF2YzftykETCej4qNNhvL+eyKPm6YZ3eu2kBcIWGsv1UXrhOd9nHBghOLMHMZ
         ftfHJkoZc6mJR3DFQeFjnYE+YelZd3Lg7vSpds3GREyj4jSofuCcCxSQuHCVgAm53Z3F
         WSufz819NK5C0NJN+eCWCtd2np9nVXjYBNk/cr7CjtqCkoJt0EmzEwwaXFTVbATdXO8R
         fQgQ==
X-Forwarded-Encrypted: i=1; AL+hErHcuqfQsSq3yeCF+g8IF7YweUNtxOTOd7EoTgag+Jg43T2jyjcNXFIgiFwRrat6Nm1dOA4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PFQbU+ki2BYM5PrDV0TkoMJ9v8STG12fJlAHeTV0jkchD4Xi+
	CuoSu2JT95/7wANoeo6k8akZDRFU681G0ysGT/c5eiDKGd3a/cb/dkWgT8MLn6sBu8M3mEpld2Z
	mxIUIHQtPrrttMdU404zfNVQtWQ==
X-Received: from jabel20.prod.google.com ([2002:a05:6638:4d94:b0:621:f7de:54e6])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:1585:b0:567:f784:f939 with SMTP id 5614622812f47-57f93f6401cmr612127b6e.51.1796771034262;
 Tue, 08 Dec 2026 15:03:54 -0800 (PST)
Date: Tue,  8 Dec 2026 23:03:51 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208230353.1005512-1-coltonlewis@google.com>
Subject: [PATCH v4 0/2] KVM: arm64: nv: Fix stale and duplicate guest S2
 tracking entries
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Wei-Lin Chang <weilin.chang@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

When kvm_pgtable_stage2_unmap_tracked() is called with a size smaller
than a tracked block mapping (such as from a TLBI RIPAS2E1IS range or a
TLBI IPAS2E1IS with a 4kB TTL hint on a 2MB block),
kvm_pgtable_stage2_unmap() clears the entire block in the shadow stage-2
page table while kvm_remove_guest_s2_mappings() leaves its stale
tracking entry behind in guest_s2_mappings.

Patch 1 checks nested_start in the shadow page table with
kvm_pgtable_get_leaf() on partial overlaps in
kvm_remove_guest_s2_mappings() and removes the tracking entry once no
valid PTE or child table remains at its tracked granule size. This
applies cleanly on top of kvmarm/fixes (including commit 8980b5ce5824
("KVM: arm64: nv: Upgrade sub-page TTL hint to maximum size") [1]).

Patch 2 avoids inserting identical duplicate entries in
kvm_record_guest_s2_mapping().

Tool-generated content:
- Initial bug discovery: automated LLM-assisted audit of the arm64
  nested stage-2 tracking code.
- Patch and text drafting: interactive Gemini session (patches, commit
  messages, and cover letter).

Changes since v3:
- Patch 1: Pick up Reviewed-by from Wei-Lin Chang.
- Patch 2: Query only mapping->nested.start instead of the full range
  [nested.start, nested.last] in guest_s2_mapping_exists() to skip
  entries that start later (Wei-Lin Chang).

Changes since v2:
- Drop the compute_tlb_inval_range() changes and return to the v1
  kvm_remove_guest_s2_mappings() approach (Marc Zyngier).
- Simplify the Patch 1 commit message and comments per v1 review
  (Wei-Lin Chang).

Link to v1: https://lore.kernel.org/r/20261119185105.626343-1-coltonlewis@google.com
Link to v2: https://lore.kernel.org/r/20261123232647.3733149-1-coltonlewis@google.com
Link to v3: https://lore.kernel.org/r/20261202001335.2306714-1-coltonlewis@google.com
[1] https://lore.kernel.org/r/20261123182312.4842-1-maz@kernel.org

Colton Lewis (2):
  KVM: arm64: nv: Remove unmapped guest stage-2 mapping entries
  KVM: arm64: nv: Avoid duplicate guest stage-2 mapping entries

 arch/arm64/kvm/nested.c | 66 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 61 insertions(+), 5 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.987.g2ec0ab4260-goog

