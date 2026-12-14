Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275187;
	b=VRIaqkkR226ZmAJc/Lu27cMk+Gpv4VYaC8JdGHJQ1eq7YQTRTLl+GGUd5WZ64YmPh1w4
	 /BxIH+FUdTopzbbsVl0efjIp3vgBIT9FlmvazpbYVReVBAATNXWN5hE2kx7AYGD8EfK+5
	 +sBgBrtxK6rJezyeImnzgprieJN/G9nixBF7g4INvAQfRXI/3GD+palAmHdivcDg8Rq9F
	 NFL1t67rthZfp+GMwsMo5dPqIeXRLhSzfYObx1G2zp5HCiH7yX980azgwyny8/iGyYz9v
	 3gKeMqGWl2VtPm9Gm/IV/RjYVEPYqGtK5snYsuc5k8rPxHE+P02M4eyvpsBlTfxgFMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=79bke0DtmD0X694YoGeKGrjwj76vc+Sg/dBgRQIH8dA=;
	b=OxFMj4feTkXCG3d9wTp+E8tpZ7iysIhAmcMbWjo7abW2e3pHB/N9bcSEp1bnI7l0WsCt
	 XPC3+g9XkEXloz7ClexSOVSOvzWss69TWe86w1dOU0da1vih03nVLQvICJu2Y1WHcGEGC
	 K+jt3PRAq1HsXqB/8pCh1COlaieHqaYBFHRB0xzzSpRFgcbuIN2IWzTa2wvuqm1biG0pV
	 1o04MxP24vBA2pVgSAbsymmfYfL/ZSFmVgOSyeyps32kvdmJ4ARXwj466XWb3u7twiy5Q
	 q12UMeBnc/d0V0FLLkciSod9feB/YDJIuHUbSiKUQRVrm+f2YAz2BtnOfW8K3RJTAiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vipinsh.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="B7Q/Tcjx";
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 571E9606A322
	for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 19:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 571E9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vipinsh.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=B7Q/Tcjx
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-7150e6da54bso4282750eaf.1
        for <kvm@vger.kernel.org>; Mon, 14 Dec 2026 11:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797275185; x=1797879985; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=79bke0DtmD0X694YoGeKGrjwj76vc+Sg/dBgRQIH8dA=;
        b=B7Q/TcjxF5HFDj3PWPx41Cb4E1+LUu4ouduY9ArK8B5rvVIPNYPIJaQZTbTNgM/eN6
         FEBCLvxL/KaH9kzP8p/j6/K74zxXS+PX3w1Kto0tliUHvfItvaabroCRVoQTocHrsntH
         VISBWbW0z1owFgIvtqr3wZpVET63jLCH09OvAe67Xy3u3A6JNZgNQP+FkhC4eoYO57+1
         Ev+2GkO6XW9QEY36K+Utk/Unsx0e6EE8pznlmIvy4/gyLeP8nvCQEGW5FHGU+hTOdndA
         K5IGrl7BQW2gwGFEpy4aX4Nkl9HVygX2RiYIfYkLtJtr6JL3EBD95wNrWDyxjhBJejjB
         DXqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275185; x=1797879985;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=79bke0DtmD0X694YoGeKGrjwj76vc+Sg/dBgRQIH8dA=;
        b=LKbx+YwuL7SkR+rGmOx7hgp6zbptKtpaqHqLmh3g6eXJl83MDesNvGUQwqFDE+hRaE
         penjZVWdjm01QxHLEMwHpIzvscqCVSCxsvs6DCObrpQYR6vv5xMfORWZv4lwcEDzzwm4
         z/o6IrGD9Pr7dUaPq+LyUTvAX/gAkHvVGWFu/b+6D1aDBhnb/DkWRr8gsnbj6EPq7NSa
         lQF+D/ofxDcTw4GrmA3htBcxnsRZ0kQOZI+p26Xd0QM/XDORQLS3U9KyNicwlrHVtPZj
         p/MVFy8ih13Ke7UHNqoij2Eo72qJpTFMR0MoQR1snfSBhP8ozQA3byy2oMWRQTEM15U/
         mtaw==
X-Forwarded-Encrypted: i=1; AL+hErGs+KiXFH8p+hO3QnM4QxTuefAesPVMXgnUyRh7IN7N2BYMYKN+Pq1PMWa/fR8yiup1Qcg=@vger.kernel.org
X-Gm-Message-State: APuU4Z936f7pB0QdV7EGLR+kvLb13WQkhEt19/zfh0WJFhvBz4l9FEJ1
	6uU3LX2wIXq/yxbRqDnaGK0cTM+LPlv7agbMkR+bijZKds8nTgx0Svq/fbWr7+hYFIHhptaaaLi
	bdSSb2cvVJg==
X-Received: from iocqz3.prod.google.com ([2002:a05:6602:a8c3:b0:9e9:e439:7535])
 (user=vipinsh job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:f08:b0:71b:788a:985c
 with SMTP id 006d021491bc7-71c62068c91mr6800619eaf.0.1797275185006; Mon, 14
 Dec 2026 11:06:25 -0800 (PST)
Date: Mon, 14 Dec 2026 11:06:10 -0800
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIACI+IGsC/x3MSwqAMAwA0atI1gZs8X8VcaE10YC00ogI4t0tL
 t9i5gGlKKTQZw9EukQl+ASTZ+C2ya+EsiSDLWxtrCnxYgmotPNJeiq64FlW5Kpp5sK03eJaSO0 RieX+v8P4vh/FY1BhZwAAAA==
X-Change-Id: 20261214-vfio-selftests-config-f577b0189dc8
X-Mailer: b4 0.14.3
Message-ID: <20261214-vfio-selftests-config-v1-0-bab31945668e@google.com>
Subject: [PATCH 0/2] vfio: selftests: Add kernel config fragments
From: Vipin Sharma <vipinsh@google.com>
To: David Matlack <dmatlack@google.com>, Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="utf-8"

Add kselftest kernel config fragments for VFIO selftests and document
how to merge them into a kernel .config. Having these fragments in place
also gives upcoming VFIO selftests with extra Kconfig requirements --
such as the BAR write-fault test [1] (CONFIG_MEM_SOFT_DIRTY,
CONFIG_TRANSPARENT_HUGEPAGE) -- a place to declare them so they do not
silently skip.

[1] https://lore.kernel.org/kvm/20261211190049.1029532-4-almasrymina@google.com/

Overview:
- Patch 1 adds tools/testing/selftests/vfio/{config,config.x86_64,
  config.aarch64} and whitelists them in .gitignore.
- Patch 2 adds a "Kernel Configuration" subsection to
  Documentation/driver-api/vfio-selftests.rst.

Design notes:
- Enabling CONFIG_VFIO_GROUP, CONFIG_VFIO_CONTAINER, CONFIG_IOMMUFD, and
  CONFIG_VFIO_DEVICE_CDEV together allows all five libvfio IOMMU modes
  (iommufd, vfio_type1v2, vfio_type1, iommufd_compat_type1v2, and
  iommufd_compat_type1) to run on the same kernel.
- CONFIG_IOMMUFD_VFIO_CONTAINER is omitted because it depends on
  !VFIO_CONTAINER and is not needed for iommufd_compat modes, which open
  /dev/iommu directly.
- Arch-specific options are placed in config.x86_64 and config.aarch64
  so "make kselftest-merge" picks them up via config.$(UTS_MACHINE).

Testing:
- Verified scripts/kconfig/merge_config.sh against both x86_64 and arm64
  defconfig; all requested options are set to y in the resulting .config.
- Built x86_64 kernel with the new fragments and booted in QEMU with
  intel-iommu, pci-testdev, and an SR-IOV virtio-net PF. Ran
  vfio_iommufd_setup_test (6/6), vfio_dma_mapping_test (all 5 IOMMU
  modes, 4K and 2MB HugeTLB, Intel IOMMU debugfs checks),
  vfio_dma_mapping_mmio_test (10/10 non-partial across all 5 modes),
  vfio_pci_device_test (MSI-X, reset, BARs), vfio_pci_sriov_uapi_test
  (46/46), and vfio_pci_power_state_test (3/3) with 0 failures.

AI assistance disclosure:
- Patches, commit messages, and verification were prepared with AI
  assistance (Gemini) and reviewed by the author.

---
Vipin Sharma (2):
      vfio: selftests: Add kernel config fragments
      vfio: selftests: Document kernel configuration fragments

 Documentation/driver-api/vfio-selftests.rst | 18 ++++++++++++++++++
 tools/testing/selftests/vfio/.gitignore     |  2 ++
 tools/testing/selftests/vfio/config         | 11 +++++++++++
 tools/testing/selftests/vfio/config.aarch64 |  1 +
 tools/testing/selftests/vfio/config.x86_64  |  7 +++++++
 5 files changed, 39 insertions(+)
---
base-commit: 1b9f56d5675fb1118f75bdb6d0f58d2d3aefe5c0
change-id: 20261214-vfio-selftests-config-f577b0189dc8

Best regards,
-- 
Vipin Sharma <vipinsh@google.com>

