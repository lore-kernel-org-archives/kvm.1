Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966911;
	b=Jt/ZgpmENXJM255UB501stHRG+OLi4VbQnN6xzpTS3Tcal7jyXQFDYZfe5gAXJSisrd5
	 trheMXj31tQsXQNl0H5IY1bR+pWD0VfzPrGTpOYWwRF5pK0MCvTcusY4q9+ZKtLBr1efE
	 6GejUHJiM2oYgb25Sjpy09HBj58KCrs0zM9CifzugHFu4Im4ZYbo2rYX9uCA7cHm1C3O5
	 oSY6gKKU60RtvbxtkF0t0BeM0JilrbBahzCL0K6ONnjesF2PlL9oAcSr2+LLjNsIIEhrt
	 jMZanq5up12nhYAwYDLs3d+UFInMP9+Dhbb4X01JNrdoBMUI4GbDI6mfQHVrySZXEqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VBRq7y0ftCcev65QwpFZLzEsjxQD2oLx4Go+37u93W8=;
	b=Jam0cVnkAsyo+A2lAOl0ta6dGR2XGQJfgOsmuI57Dvzm082Zxxu0vESTwywa1gzPap8h
	 jjFjhpb7TH0dV1GLO8bFZnTSCepgzSAsGMQXYmEH4ande4ZQajstiRsNJ3akQ+QsVKUwS
	 tfTszhz14f7pvOLPYRliwtL+GhJQGlUEWmNYGuiKgEIbTUOZ5wumL56odQ5kLQnGNZUfc
	 TRnCkSMmswvWIjAvXarHhagpfr0bZfbuqTOZL++4wceldwALmcKbrzDHkbmOsVQswDN9B
	 NWpwHcd+hK+fMcsGj37L7IPFWr2E/WpptvyfHsaDH4PrGN06yZVpo77Hsvvvf/IWNpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCitgVaF;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23810606A333
	for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 19:15:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23810606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCitgVaF
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b7d5547177so10198987b3.0
        for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 11:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966909; x=1798571709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VBRq7y0ftCcev65QwpFZLzEsjxQD2oLx4Go+37u93W8=;
        b=JCitgVaFcgIe22USJjv8tDFkIi3iNfUpJOFZfxUkDB5SYbZUdkYwb0XGXf1EtofSS7
         WdxbxY3Z8TlwnXqjCHM8RWo9wy6NC2Q+ghblVgQjqg3dcYF5pHn28ZVX5910yxBpvSvC
         +HfEeRVTOSZQ3QKT4CEc2ImfBHNTNHAT0rlI2gs1puSABH3vKs8MhW1mK45niIAldFfA
         YvtlWExi6qyA2GfWDo6wbs3YqjoM5uX83z+Ktu6jwJ1Nnbc8V+rGNiNgmK5q8spr5JVA
         nSR1sANgS5k/5r4aWcA2/wS2uylWeVhw1BUV/gemEOkR27g2fssdGfSiq49YPOoYDgTX
         hpOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966909; x=1798571709;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VBRq7y0ftCcev65QwpFZLzEsjxQD2oLx4Go+37u93W8=;
        b=DVwN1Ugc5oBeSIeM0L487mSvQwkIt9+62/QzmVreJKpVTXf8PGLoxE9u32+2CrAjIf
         ElsW3F1dFrvrq49UixFJ61MOjA46tWQafwOWHkJQFVpd0AidFxAKyxaxfkulduUnvIdt
         IyjTmQEd02/0bIRa1bE9IZSq1AaeRDAv4NEnqbL69+y1dnB3bIyMpzTEYFFwYg71uXIr
         ejmDN3W4o5SwroAIN9U8Ez6b52hLPRDS+x0zAoF8Z0HIj1+T5On7mkVWvDgLmugYMKaa
         In3Lq0CN7S1YdT/yaXXBRH2ou/unqZ7ZOz47PiKDPI+qdPvgDAuEapJUyRdT0kCM8hJt
         CgBA==
X-Forwarded-Encrypted: i=1; AL+hErHREnrLriMqlRw7bLKrSq5xZi7EGpABhVpG0L/t7EVILmvSc/IflDSr0RuNgvvTUh3FtGY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8iC7kWaqVZmsoPmkJ8YO6nEG6QWFYlOm9J8sfsyG+FA7Otco1
	vMLSjAdOVvRwvzPYlwc+aYFRgeHHEYNwSIFpsaeRxdGHfCRNiZUVjz5I
X-Gm-Gg: AZFdTZd+u6BszsfRfUUPNGANfgmwrpnV1UCYGtsbvuJvB94Wpbesd2eERTePtRlqzRY
	lLR5OVzMHgoIQRUTL5zbPJMv5P5wOvm4Qkf679RBh9I/GEwKXitfXIM8BnfeC9u7SBdH1xCyxrU
	bUHOp2mhh/9d6nIY5dhyz+h0kLdTt6CZU9EqHLMDuuEYLcJ215J5UBYzW4fBkGi7sgw+H02g3zF
	8tf9+Eydl9xxBPrYcfgcOfUyoZczEQieDjCXVmZ144oITZTgvBMRmMzWICtS/h4hWKjlUxa2PD0
	HHKXIeiYxRRJbKjXPpMQt1pFK2L0q3moi7iEnqDQu1+2W3103TX6VYPgk131CKa2LMrG6pUTbRu
	Y/ZRHZhHqIzrevxJ/r3XNuyJz0mJHd08zTqYjtoxS05fURf0K3kdLzoDssoXz0grO6SBRVyGG3F
	pl8bTndUY9rB9fKsyX8V9V1M1QZ5LO+J7brouMBzP2hB/Exh4OlUHTCOYyJEZbgzdMYTlQVVUS5
	1mjagNeXqlDlwLrT2HVaCQruu/yaGSTv4586U9Pb7SOmDuKGBqT/ybkBVCak/hGyFgsbTjtokrF
	BmfTozqD3/g1olvrvAjJ/HBG7Zvox/kKmDYwJ418L/TW/6+SUeWa3J3+R8X7hEyYvVdjfuhNWq5
	KYUs8lg==
X-Received: by 2002:a05:690c:c159:b0:8b5:240a:1b12 with SMTP id 00721157ae682-8b919322d98mr7237017b3.22.1797966909042;
        Tue, 22 Dec 2026 11:15:09 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fd34sm50252537b3.2.2026.12.22.11.15.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:15:08 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Longfang Liu <liulongfang@huawei.com>,
	Alex Williamson <alex@shazbot.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	Yishai Hadas <yishaih@nvidia.com>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Giovanni Cabiddu <giovanni.cabiddu@intel.com>
Subject: [PATCH v2 0/2] hisi_acc_vfio_pci: Two fixes in the resume write path
Date: Tue, 22 Dec 2026 19:15:05 +0000
Message-ID: <20261222191507.298582-1-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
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

hisi_acc_vf_resume_write() in the HiSilicon accelerator VFIO driver has
two separate problems.

Patch 1 makes the compatibility check gate the restore. Today a rejected
write stays in the stream and is loaded when the device leaves RESUMING,
and after one successful check every later resuming session of the same
open device skips the check.

Patch 2 takes migf->lock before the write position is checked, as was
done for the QAT driver. Today two writes to the same migration file at
the same time can both pass the bounds check, and the second then
writes past the end of vf_data. samples/vfio-mdev/mtty.c has the same
order of check and lock and is not changed here.

The two patches do not depend on each other and apply in either order.
Both are based on vfio next f920bde87fe6.

Changes in v2:

  - Patch 1: clear match_done in hisi_acc_vf_disable_fd(), as Longfang
    Liu asked in his review of v1.
  - Patch 2: no change.

Testing performed:

  - kernels built from vfio next without the series and with both
    patches, in x86_64 QEMU/KVM guests with KASAN and lockdep;
  - the driver file of each tree in a test module with a mock VF;
  - patch 1: a rejected stream is loaded without it, -EINVAL with it;
  - patch 2: two writers forced to overlap; a KASAN out-of-bounds write
    without it, -ENOMEM for the second write with it;
  - the v2 code gives the same results as v1 in these tests. They do
    not observe the line added in v2: the driver drops a disabled file
    right after it is disabled;
  - x86_64 and arm64 W=1 builds, strict checkpatch.

Not run on HiSilicon hardware, a real VF or arm64. The test code and
the logs are available on request.

These findings were researched and validated with substantial
assistance from LLM-based tools, including Codex Daybreak, DeepSeek 4.1
Heretic, Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the
series and take responsibility for it.

v1: https://lore.kernel.org/all/20261221030820.2624632-1-jameswidner2@gmail.com/

James Widner (2):
  hisi_acc_vfio_pci: Only restore migration data that passed the match
    check
  hisi_acc_vfio_pci: Fix f_pos race in hisi_acc_vf_resume_write()

 .../vfio/pci/hisilicon/hisi_acc_vfio_pci.c    | 54 ++++++++++++-------
 .../vfio/pci/hisilicon/hisi_acc_vfio_pci.h    |  3 +-
 2 files changed, 38 insertions(+), 19 deletions(-)


base-commit: f920bde87fe6c62b993e72e9a1eeb4cff7cf4268
-- 
2.43.0

