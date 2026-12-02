Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170417;
	b=R0YdvUbKQDBBhdeOlW0M3/8vkWRAA4nLGgFXQLxntikobRd7DOp/CK0yl0kiY+XY5ET5
	 XMngP9ycJg3BKSVyFfr4g7rE7N1c6atXVP80CYpdlP+/Axr9DgDo4k3L+yQ5k3n+8iFag
	 0Gqtyw3MCnsWXLUqet1GcWQ09JXCGqnuzTSwoRawLD1Ru7nrFWskhblfEz4DjL9QLVMSq
	 K8pG2TUDg/wbpN+j/PPOwlGNa+vViFPIQzypRq5UV89q8LMOta3o8Ol/3Fq6yBAuXTZv1
	 geDwCkzt/bikERrdobhlPDmeawRs6H1WPqqx3xXTHSCurMotO5MUfyiVf6t7kOWuvpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=6ubN7lpVy5IhYSvhZOUjx0AkeER6q/clQ4Gug0ifQPg=;
	b=cz7kO2KM0akEafEajxfUJX9GHFYY+U9DQA/BvI8P1rWOofK64P8JvBDpoPNcfnNSRrua
	 jgxAkeKUHGueYuF+IOaLqnB+Zvme8bWVB5h/2NA9efomjeZ+WUGjDlIYC8MnZbGGBOYIm
	 PAtbT3UOZbY4yGmVtTWbjUiqZnPqmjoetY7GoWnOxJVovMMznEQQY5Vk9vJzE26DEjmXb
	 RYDK74gC/O9JyWGS7NeLNXS8YbnXTFQqtkAakcc43GeOKLzZdq6R9o/m7dFFDENLIHMo4
	 bfWQv14WZK1GLoUppugmGU9r0QU74hQCQGHTCXhVF/Kcd3kv4LypfvVc4I795h7z4Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=blqVVcyc;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D630A606A32C
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 00:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D630A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=blqVVcyc
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4c7f887ac6bso20815381b6e.3
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 16:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170416; x=1796775216; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6ubN7lpVy5IhYSvhZOUjx0AkeER6q/clQ4Gug0ifQPg=;
        b=blqVVcycmPkSKDrdO7WgKuRO3qvzk3gZLsScvCP223SPvubZBOssMc/oz2fSLqnNLm
         3o3zbAQOCvNNJ8HGngwpXdxnNYTXnKxTARDxAyiqoxb/U525Ih9wl+Jl5HZuSI5s2f3u
         42ml8oSMfKiPX+OVlya3WuHqPZeNP+S4Ru0ItDx5Y63FPqSrU85GJQXnz56Ky2ZCW/Ki
         gIiWXnfh7YvLSDGwnG9GYTCT3PYws2PzvvW8QBvny18whBC//a3Rq449TZREsqINrAE6
         ADZ4/Ltf0B1cq/gBteHkqjZ0m/fRVRAjRc+lUX2X3b+GsMAOu64kIFd6/c9UOOKYSXdv
         doDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170416; x=1796775216;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6ubN7lpVy5IhYSvhZOUjx0AkeER6q/clQ4Gug0ifQPg=;
        b=Gzwat3FUziML15MgR0w14aqCZ6QQCK4Msb6aHpGRqguT+YUrh/aCQIR4ESeaM5iSdc
         yTQbeJexLgK+/Ew2hPDW1TYUIL31JuUcUTSs+Pj+YPATTfWTYjj9P8YTmbEXliqCVWqq
         /mBK3kYHbDGwY3ROQwdP8jWzswGl8EvYloQMy3gBcdv9UTnbPtUxHgU280gYnI0GbYpc
         1btqcDODNiEnLfhXmGSi4g1hF68wPHZ3cX5aTb64ZNIqA0MCdCwotVtee2Or4fMMeBk6
         gZqImtWO/UWTUCDpUioBBAap/Sn2AsvE6MJwRdSjQt6P7r92tnZldHP5q3A0AtMzHdU8
         Wohg==
X-Forwarded-Encrypted: i=1; AL+hErHDVPGE6yhJX+3Ln+XNxeLrFebXF+Eu1ZI2EqTY24h/2DUIi1l1DgPcH6XEmB9pthFbR0s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jzuCO6aqOtb11NrqSEKgX9OC8+7jsLrLWdMp94NUpyfxSk7Ib
	aTt7CH5056SxyST7G35YXH4DQitohheJTvhqwlUJxgxogWQcgRTyrLv8zmS1knLy0lRHN/w1Jc1
	cwJwVCKgAbDfuFcKTxRLFYqVZwA==
X-Received: from ilben14-n1.prod.google.com ([2002:a05:6e02:510e:10b0:516:ba98:55b6])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:319b:b0:4f5:eaac:5173 with SMTP id 5614622812f47-57a0b84fa3dmr35022035b6e.57.1796170415520;
 Tue, 01 Dec 2026 16:13:35 -0800 (PST)
Date: Wed,  2 Dec 2026 00:13:33 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001335.2306714-1-coltonlewis@google.com>
Subject: [PATCH v3 0/2] KVM: arm64: nv: Fix stale and duplicate guest S2
 tracking entries
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Wei-Lin Chang <weilin.chang@arm.com>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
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
valid PTE or child table remains at its tracked granule size, leaving
compute_tlb_inval_range() untouched so this series is independent of
Marc's sub-page TTL fix [1].

Patch 2 avoids inserting identical duplicate entries in
kvm_record_guest_s2_mapping().

Tool-generated content:
- Initial bug discovery: automated LLM-assisted audit of the arm64
  nested stage-2 tracking code.
- Patch and text drafting: interactive Gemini session (patches, commit
  messages, and cover letter).

Changes since v2:
- Drop the compute_tlb_inval_range() changes and return to the v1
  kvm_remove_guest_s2_mappings() approach (Marc Zyngier).
- Simplify the Patch 1 commit message and comments per v1 review
  (Wei-Lin Chang).

Link to v1: https://lore.kernel.org/r/20261119185105.626343-1-coltonlewis@google.com
Link to v2: https://lore.kernel.org/r/20261123232647.3733149-1-coltonlewis@google.com
[1] https://lore.kernel.org/r/20261123182312.4842-1-maz@kernel.org

Colton Lewis (2):
  KVM: arm64: nv: Remove unmapped guest stage-2 mapping entries
  KVM: arm64: nv: Avoid duplicate guest stage-2 mapping entries

 arch/arm64/kvm/nested.c | 66 +++++++++++++++++++++++++++++++++++++----
 1 file changed, 61 insertions(+), 5 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.911.g883d8bcb20-goog

