Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144932;
	b=H0G3R8LoFYdn6yLnfuP50j8oX9fipARVVkmfHwW6QE3d7lZWRNszF9BMrWjjO0lHwQK9
	 eqEnzQapYrvgLPm4bFT1fCL6PtNBHLSlE22DF+vFNPgJEw1uJzzeStVcfxMxMeCDFlheO
	 9VOjww7uQQzbLSF/cfcj6LYefrJGV0P/LfwnLWuqA2k8UNhHl6Zbq2VSom2blkGYEdh7x
	 Fc7lgAwGte1729SyDOOeBMvx8wGwx7W7d63TVlMirm5ImZpWMWkR4qEN1fMSFLb76JmrU
	 dhDG5BjfjpZwfXA0ASLonMq+hbqHjuec4q9M+Jxgd2UiyPob+GxrZxu7gysVYpGzM6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=S/GY0T9ridP2sxPfWGG2Dy7jN5WiKDmNgMx1nvI3UXM=;
	b=dHrPXXTFmzp0LjsSm4lE+ZZSmeBg85KWjTzDH2IcODUjjvDFf1PRcfATJoiBD2tsCYKI
	 VbPz8UXFFlp1+hqVZHRi4iQ9WE/ART7HH4QOvXc6HKJPuoYklCry3Uj5EyF5qSLKRKL6R
	 spo6WAN0raZbp5Ke97H2H6Xl5M0SE3oqpopgfNnU7v4GFViMD6O4JrfIjtb3DOnllrrWi
	 +zAeDvxtuYYgvgiTfcHIvveWwOlK52MOerUg5srz5mH0W0q6LrVI9VOfSWqH+nWBOSowu
	 w170evxXdOpN2m/7elucc2dLbkY3/DqmIcx1lyLgoPLolxORmYAFfa2o9XykfZkQhyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jrhilke.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ojWCLD2Q;
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7909606A32F
	for <kvm@vger.kernel.org>; Tue,  1 Dec 2026 17:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7909606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jrhilke.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ojWCLD2Q
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8a0592d4539so13940350b3a.3
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 09:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796144931; x=1796749731; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S/GY0T9ridP2sxPfWGG2Dy7jN5WiKDmNgMx1nvI3UXM=;
        b=ojWCLD2Q16WJWHtnoospaMnHYpygLfHtXyWWfThNkuagGAcY0NQDsgyQIY8mIDf5K2
         IuM5JcRdSCBDZWa0uA43bYSuG1FQzCGfRkDZPZKd7+zjI6oGWUY+mlW2vUlVuwTEX6eX
         2bHWv9sMf2FqRjEyGz+9n/BkXGTHTCnPVVIiiGIa0WsjsiUSg+Q8x4KEAG8H/edRO4mT
         rXxxDz2SzoKtKq6WgJSn1hfQ8J4XL+dOJBsoC6XnbBSscZGa+NoX2Y9XTWkiHEY0SXq5
         r089htrltqmXWjX0uItFcF7S2v5KPxFh4hy2InrvAwDlPgMIPQ50hdvz95U8Mml/8UFN
         CfrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144931; x=1796749731;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S/GY0T9ridP2sxPfWGG2Dy7jN5WiKDmNgMx1nvI3UXM=;
        b=U4kGGDX31jwbuEN8N5GLt78crMxxwGL5dOpmoIwux2fMdHPt3Fsp2i+jzPY9+dxusi
         HfPBeg7S8IczfS/qFmgKgDOjuhxL74ckyh8b7P1dV/LETeF+85yVPah3PrS5aUR4COMX
         AqDaHT6N3w3jdAN5n97EV0uJNwXLOtPZdXImJPfV31iop9Ei5ZprHaUKUBXgqFg6p1x6
         DxtgwYGSOqFe5VUwqXilnZmzVI0oHZbp+0jkJNSkKRZTe0rs4uKsMkJjiyonCitNSzgN
         OgU1aMod7uynwCVwEccntPH6wmmzwcoV/yfv9sTKQ1tgyHOya7NoBQoVbnF92tVl+lae
         ZlzA==
X-Forwarded-Encrypted: i=1; AL+hErHlfEsobKHVfMG6eUUOeIed8+g8KRZ9slFGwIgSL2KVmajNWTG20WRCqPmU0NRa1PLSBc4=@vger.kernel.org
X-Gm-Message-State: APuU4Z852NuFq4+zYrhMThNMImRKp5VvuK5bEtTqD968hrTrgF6U+DWw
	sDshWidJOGmmAb8/lJgpm4q5tUDB8ltgyojdeH1QbJt2yIExFP119PsMRsVAn9OKV7VYFjQyGa7
	2aF9rv6hl
X-Received: from pfak11.prod.google.com ([2002:aa7:92cb:0:b0:891:b886:dd4b])
 (user=jrhilke job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:2e91:b0:8b5:f313:9f40
 with SMTP id d2e1a72fcca58-8c87d322aa5mr35992202b3a.49.1796144930659; Tue, 01
 Dec 2026 09:08:50 -0800 (PST)
Date: Tue,  1 Dec 2026 17:08:47 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201170849.296378-1-jrhilke@google.com>
Subject: [PATCH v10 0/2] vfio: selftests: Find supported devices for testing
From: Josh Hilke <jrhilke@google.com>
To: Alex Williamson <alex@shazbot.org>
Cc: Josh Hilke <jrhilke@google.com>, David Matlack <dmatlack@google.com>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Sean Christopherson <seanjc@google.com>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

This series makes it safer and easier to find and set up PCI devices
that have a VFIO selftest driver:

- Patch 1 makes setup.sh refuse to unbind devices bound to a driver
  other than vfio-pci unless -f is passed, and adds -h.
- Patch 2 adds list_supported_devices.sh to find devices on the host
  that have a VFIO selftest driver, showing their selftest driver path
  and current kernel driver binding, and updates vfio-selftests.rst.

Changelog

v9 -> v10:
- Add patch 1 to require -f in setup.sh before unbinding a device bound
  to a driver other than vfio-pci, and add -h.
- Print the current kernel driver binding via lib.sh get_driver() on
  each device line in list_supported_devices.sh.
- Print "No devices with a VFIO selftest driver found." to stderr and
  exit non-zero when no devices are printed, including under -q.
- Add -h to list_supported_devices.sh to print usage and exit 0.
- Use disable_denylist=Y in print_denylist_note() to match
  is_denylist_enforced() and vfio-selftests.rst.
- Add "Keep in sync with" comments on DEVICES and DENYLIST.
- Refactor list_supported_devices.sh main() into format_device_line(),
  scan_devices(), and print_devices().
- Document setup.sh -f and list_supported_devices.sh in
  Documentation/driver-api/vfio-selftests.rst.

v9: https://lore.kernel.org/kvm/20261120012553.3745742-1-jrhilke@google.com/
v8: https://lore.kernel.org/kvm/20261118064309.219592-1-jrhilke@google.com/
v7: https://lore.kernel.org/kvm/20261106051726.3964374-1-jrhilke@google.com/
v6: https://lore.kernel.org/kvm/20260602222941.3133236-1-jrhilke@google.com/
v5: https://lore.kernel.org/kvm/20260602185615.3025904-1-jrhilke@google.com/

Josh Hilke (2):
  vfio: selftests: Require -f in setup.sh to unbind a bound device
  vfio: selftests: Find devices that have VFIO selftest drivers

 Documentation/driver-api/vfio-selftests.rst   |  25 +-
 tools/testing/selftests/vfio/Makefile         |   1 +
 .../vfio/scripts/list_supported_devices.sh    | 306 ++++++++++++++++++
 tools/testing/selftests/vfio/scripts/setup.sh |  41 ++-
 4 files changed, 363 insertions(+), 10 deletions(-)
 create mode 100755 tools/testing/selftests/vfio/scripts/list_supported_devices.sh


base-commit: 076d7e989cb69f6ded7d60f2a080eb909930061b
-- 
2.56.1.839.g22a8290db9-goog

