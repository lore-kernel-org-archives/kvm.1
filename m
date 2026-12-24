Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075257;
	b=QLv8+3hCoD4plU45d0QVHuvcrDDBsTCizo2zYiavc1sodTIkaW88TSe0Ee0J3+59q66U
	 fo1jZ3juuhiv037tvFkbV/PLjB7bqP36Mn8MjkR8Mw4jd2eJQ+Dwi3ojiv4SdXU9cD1eu
	 15++zgOrMTdJAhoQNYVNpC44PtZLouBoH+p4KMx80y3OQ2zVZXpUhhq+qQ4HgRR7yfFHR
	 Or77wE1t8SrH+tDE9orAtlR0ecwNibuQXmrcw/fJpOlCFS73aMH03A3yVshf1/Rm2CUQK
	 DfWT9WaTZ8TIe31ffsYSF0JDNNED8t8an+tezaSwziKIY9QmW2P5hLx9yIgCfdUL9+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=c4cP+DzkAszDp9kDFZtDCYjWF6os7kpf7BWGAiaMw5A=;
	b=ldkfQ6orrshqYqY0d14BzDgt0SiZ54yjCGxD1Zf50tc7dmnFmvvsE434UgQgw9CahC90
	 bpM7Q+zdgpo7iHKycTS+M2tNgXT2isibkZ707X2tQ1f8+WSe5bAptxRAGZtZl3auCV2j8
	 lT0Z7yI4Dg9RiZBYoNXFweXBT0ULVrpnK7vLwjwSgsDck4mosH0J+zHOeFelRJVi0RME+
	 L4YCATwXV3/hqVF+B1LWSadhiniI2GOAGqAXGrKpx/AxRtMNI5NSzmXacZxy5uv7NttaA
	 89VdX3NHy+5P+ieNb912srBJ0HR6HLM6ljQ54UyWZksiZfoav7U9lq3sODIXNSkVi1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--afranji.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="P/0KGpGv";
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C50606A31F
	for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 01:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93C50606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--afranji.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P/0KGpGv
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so3355059eec.1
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 17:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798075256; x=1798680056; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c4cP+DzkAszDp9kDFZtDCYjWF6os7kpf7BWGAiaMw5A=;
        b=P/0KGpGvpOh/QBVWnGV8i8C+EhHBZzYeAjiS/W3OXSU0xM0DZ9n4yrUFZ5WQ3wqZoB
         fFXb58e9rNZXlRUgmsxz4CM769fwGDITajrbplTEViKlG2z1+oWGZ4bIXkJig2UcAb1i
         7QgH/99XPGrWBk0Rk5haRifM5qGXEejYDJnfiJFIrV1DACxMd2FmgyoDUjc/r++hljKh
         6dFn8t3zmEM4tmtdCZ/ZIAXA64YaXhGuICoY7HCgE7HqQa8iYRoGcPLrZC4EbN1aRik7
         4x9n8cEnwvumvt27JeutJyiVLvrhjjTJLHGjY2nBSXhLjo5gGZv55OdC90Os83BHCvLO
         4xzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075256; x=1798680056;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c4cP+DzkAszDp9kDFZtDCYjWF6os7kpf7BWGAiaMw5A=;
        b=2BLMb8FK8LT9KvV8tQNtRDl6a+JohMoc8PU+Ssq+mtRumPq61BuaspY+NoDh+bR2YQ
         nAAWNVJ9NTr1+dLpCm3NHfdSzLfMRzX+C7Nc24fpEc7h5JDFLUFRC3JVQL3qiHZ24tO4
         tpw5Fj4NyGq5dTAgQsAof276onhGouMK28FO3kZ5IEItyYtktdyrn/NU5G82QkIGfxsi
         PkuqPPz5yi8JiekRq4IRve1zr1oOcDHO5Jb+Ew/nrsrfJfx84Nuupft1rtm1PKvcIymY
         Zah/jbGbWDIN/+pF4f0p0bZ1Dm/kVCHa+nde5zh8GS4B1DDuFi5ZHdpVN2c5uklf6YvD
         6d4g==
X-Forwarded-Encrypted: i=1; AL+hErFvc+Z45cCDH2Bh2OOb9iCBR78F8hAVkegz3M28zYE0lC+fPBk0JQyhDJLQcR2lUB+fA/w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhvbKaG1pOFPZQuyMqxtb4LnyXcibKb3MeGyEVgfx007Mnfou/
	IgUIXurJE65o+h0mwpSJagQqw698l6+YeET8XwQly3WABVVidZcPUsiWgYY9AVw2Of1DJYAkKFl
	75npQy5MA4A==
X-Received: from dlgj8-n1.prod.google.com ([2002:a05:7023:e48:10b0:1a4:c892:b166])
 (user=afranji job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cbdd:20b0:1b7:7637:2511
 with SMTP id a92af1059eb24-1c9b731b75cmr6482978c88.13.1798075255302; Wed, 23
 Dec 2026 17:20:55 -0800 (PST)
Date: Thu, 24 Dec 2026 01:20:35 +0000
In-Reply-To: <asncgdZbLRuPAEhu@yzhao56-desk.sh.intel.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20260928090729.15468-1-yan.y.zhao@intel.com> <20260928091021.15583-1-yan.y.zhao@intel.com>
 <90ecae2e769c85d5c32a2d31f004dd007f4f6774.camel@intel.com> <asncgdZbLRuPAEhu@yzhao56-desk.sh.intel.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261224012035.1925124-1-afranji@google.com>
Subject: Re: [PATCH v4 07/17] KVM: TDX: Add core support for
 splitting/demoting 2MB S-EPT mappings to 4KB
From: Ryan Afranji <afranji@google.com>
To: yan.y.zhao@intel.com
Cc: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>, pbonzini@redhat.com, dave.hansen@intel.com, 
	seanjc@google.com, kvm@vger.kernel.org, fan.du@intel.com, 
	xiaoyao.li@intel.com, kai.huang@intel.com, thomas.lendacky@amd.com, 
	tabba@google.com, vbabka@suse.cz, david@kernel.org, kas@kernel.org, 
	michael.roth@amd.com, binbin.wu@linux.intel.com, linux-kernel@vger.kernel.org, 
	chao.p.peng@intel.com, ackerleytng@google.com, nik.borisov@suse.com, 
	francescolavra.fl@gmail.com, sagis@google.com, vannapurve@google.com, 
	farrah.chen@intel.com, chao.gao@intel.com, jun.miao@intel.com, 
	jgross@suse.com, pgonda@google.com, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, Oct 10, 2026, Yan Zhao wrote:
> What about:
> "Something severe went wrong. The VM is going to die.
>  No need to unblock, which could potentially fail as well."

The mirror page table is updated before DEMOTE is called:
tdp_mmu_set_spte() updates the mirror page table and only then calls
handle_changed_spte(), which invokes set_external_spte() ->
tdx_sept_split_leaf_spte().  So the mirror page table is written on the
expectation that DEMOTE will be called and succeed.

If DEMOTE fails, the mirror page table does not appear to be restored.
It then describes 4KB mappings while the TDX module's S-EPT still has
the 2MB mapping.

With the mirror page table and the module's S-EPT mismatched, teardown
of the VM will fail to clean up: KVM zaps and reclaims based on the
mirror page table, which no longer matches what the module has.

Is this expected, or should the mirror page table be restored when
DEMOTE fails?

Thanks,
Ryan
