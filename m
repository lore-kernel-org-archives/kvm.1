Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985321;
	b=dEYwYngSHIms+usOz4cz44W2Ju0CROENZUh2BQMxaEg4ilGnAeYHROQqre+s4atqOiE6
	 nU+a8+Q8YgmMFuAz2BKGIxoG4fo8f+jFqja/LYg1m4scqttaThdTmznzsyUrhktMKt5Zh
	 ygTpB8V5eKkvxTT/gveipx3rVT1ktLMYWcIXgR4E/A7y76SYQLibLm4Cwf724TRKz/5Qo
	 tMlGsC3bVrylwQukrCteA8FdfmjoSWAwWrkezOh4me/Ejju+8zbEz1Fls05dO9uBm3CwK
	 borcMR8odjVDRLoqifyyTscClC2aagd+ofYCqAMFTKRZFSeSvmsdVbUPAdJGEDNpXPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=2JEIRSDJtHxb9OKkZWxQEjW/2ekzSFtFVmDMKkCh8A0=;
	b=zqNwZAxMJPzOGiX8VRaoblNe6r05bPPajBw2xogb6xQ6Sa4FpjL4o5dv26mSRd5XwjxB
	 LHjQX/eeZZ5IKasMX/j4AKHf2kMKWSUT25ij9YS2WneKrvyOQDpHy1LfbgHgd4nMeHh03
	 KUO6FOJvcT7NUvF4A9voDU3h2j+n0vCPTDyrUR+7TBQtTfJhH8nqYkqXM3v7qGtRl/a4W
	 E4yWtN3rd0cTCWZK5kiNxNt7ZKQ4AsnKJHzbGYKq5Jm0RT7yJkJ1j1DFath9xm7ZvvGez
	 9be8DYkTjRAArPSzzfFo/iC7meCtuqe7uM9EYSErk7BmxCYUoc4qVjjPy/htcla6elw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cFhIfZji;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56CB8606A336
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 00:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56CB8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cFhIfZji
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so2626817eec.1
        for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 16:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797985320; x=1798590120; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2JEIRSDJtHxb9OKkZWxQEjW/2ekzSFtFVmDMKkCh8A0=;
        b=cFhIfZji7DCi7QcBrVtnAguE4726rQiklMVwX91DSwyBlhslnlo8fPKbfL6RL07a+2
         c3/f4yWWRAe3rlbS1RexegrfvcXLBppgjBuwN422t+P8GSApuXj5pLXPLU9BWMMD8Np5
         ELFIE5wf0cyTtaVt3DksO3DeyzwvI5PpXemIbqgEd0Mhq+1B4RUKlEud1Kfc9ci78nn5
         pq0bIIhtrY4PP5nodOPTXhFZ9ibMEUFvX73A+iguJQo6/s26jWbDe/XK7YDRVyGY4M+r
         wnkqLt4NG9AbAJ3lZkY2O0icmCNW4rnt3U3ASpFEaeZxpY4/ksLXD1/tHFBDBA7MNDBk
         4TYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985320; x=1798590120;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2JEIRSDJtHxb9OKkZWxQEjW/2ekzSFtFVmDMKkCh8A0=;
        b=CRyGdn6864MXp+iJW6QGK45FLgyVFkeFBPqqcSYmZ1NWll/gEhMUC1Xiyp3D7094wZ
         PskGsDBQLzMycySwLmE0kWkq/fmIn6JELqO4rs2R+SFHxkyvNBeOBvZWpoeaRpoXVzR6
         QUSHCK+cxGkVmq4n5Ke8kg9o8fIBZE7CwMEQXhdcaenTOtTGchW/6VWoV1hvhTxXhNw8
         OVA9YRrp/GzbW2Od2DmlvKe3RMwEbF9UxzC5lieUD+JghC0q791K/ff7T61kqEVxjGwB
         V7mbh8CvDkjrXynbpvUoMKHMIcpD+315v6k5kugnExx5cDMcEv8HVntDjOQeG1yMbMDX
         MYvg==
X-Forwarded-Encrypted: i=1; AL+hErGVLUSZnPGDuRObq1QUbXZ7RCzEQszfFd0v5wUEliSUUt/KR58SoU/GzQI1iNlJDYhJxXM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYyE3jSdxW9QBf6ElZ4PXpopM9O0Wl9luME3Se4yFselqxbXOZ
	h4w2IdGwHbd0bfbyDNTpC6WvYPHEynKUFDFhfF0rYz8i7l/qXI1Mk9RIuUntKZmyjovJrqIeGBg
	Uy8oro0ApnCidFCv9Gi809WgZ4g==
X-Received: from dycmf5-n2.prod.google.com ([2002:a05:693c:2385:20b0:38a:a3f2:96e2])
 (user=almasrymina job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:d507:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38b1487aeb9mr5629289eec.1.1797985320142;
 Tue, 22 Dec 2026 16:22:00 -0800 (PST)
Date: Wed, 23 Dec 2026 00:21:55 +0000
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223002159.724622-1-almasrymina@google.com>
Subject: [PATCH v5 0/4] vfio: selftests: Add BAR huge_fault write test after clear_refs
From: Mina Almasry <almasrymina@google.com>
To: Alex Williamson <alex@shazbot.org>, kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Cc: Mina Almasry <almasrymina@google.com>, David Matlack <dmatlack@google.com>, 
	Vipin Sharma <vipinsh@google.com>, Shuah Khan <shuah@kernel.org>, Matt Evans <matt@ozlabs.org>, 
	Raghavendra Rao Ananta <rananta@google.com>, Samiullah Khawaja <skhawaja@google.com>
Content-Type: text/plain; charset="UTF-8"

Follow-up selftest series for commit f920bde87fe6 ("vfio/pci: pass
FAULT_FLAG_WRITE to vmf_insert_pfn_pmd/pud()"), which Alex Williamson
applied to vfio/next for v7.5.

Add reusable libvfio helpers for RAM-backed BAR discovery
(vfio_pci_find_ram_bar()), transparent hugepage PMD size lookup
(sysfs_hpage_pmd_size_get()), and procfs smaps / soft-dirty operations
(procfs_smaps_info_get(), procfs_clear_soft_dirty()), along with a
vfio_pci_device_test regression test exercising both read-then-write
huge mapping upgrade and initial write faults after clearing soft-dirty
refs.

Changes in v5:
- Rebase onto latest vfio/next (f920bde87fe6); drop Patch 1/3 which was
  applied to vfio/next for v7.5.
- Patch 1/4: Rename mem_bar -> ram_bar throughout and
  vfio_pci_mem_bar_verify() -> vfio_pci_bar_is_ram(), return 0 / -ENOENT
  instead of bool, and switch BAR accesses to readl()/writel() (per
  David Matlack); use vfio_pci_cmd_set()/vfio_pci_cmd_clear() (per Vipin
  Sharma).
- Patch 2/4: Split hpage_pmd_size sysfs reading into lib/sysfs.c as
  sysfs_hpage_pmd_size_get() backed by sysfs_path_get_u64() (per Vipin
  Sharma and David Matlack).
- Patch 3/4: Split /proc/self/smaps and /proc/self/clear_refs helpers
  into lib/procfs.c and libvfio/procfs.h as procfs_smaps_info_get() and
  procfs_clear_soft_dirty() (per David Matlack).
- Patch 4/4: Update bar_write_fault_after_clear_refs to use the new
  libvfio helpers and readl()/writel(), and remove internal kernel
  symbol references from comments (per David Matlack).
- Link to v4: https://lore.kernel.org/kvm/20261211190049.1029532-1-almasrymina@google.com/

Changes in v4:
- Validate in vfio_pci_find_mem_bar() that the matched BAR is backed by
  memory via complementary pattern write/read-back while temporarily
  enabling and restoring PCI_COMMAND_MEMORY, per Alex Williamson and
  David Matlack.
- Check /proc/self/smaps on the BAR VMA for "sd" in VmFlags (present
  before clear_refs and cleared afterward) instead of checking
  clear_refs write() for -EINVAL, read runtime hpage_pmd_size, check
  THPeligible, and verify inverted/restored read-back on both sub-tests,
  per Alex Williamson.
- Link to v3: https://lore.kernel.org/kvm/20261102230445.3993629-1-almasrymina@google.com/

Mina Almasry (4):
  vfio: selftests: Add vfio_pci_find_ram_bar() helper
  vfio: selftests: Add sysfs_hpage_pmd_size_get()
  vfio: selftests: Add procfs helpers for smaps and soft-dirty
  vfio: selftests: Test BAR write faults after clear_refs

 .../selftests/vfio/lib/include/libvfio.h      |   1 +
 .../vfio/lib/include/libvfio/procfs.h         |  15 +++
 .../vfio/lib/include/libvfio/sysfs.h          |   3 +
 .../lib/include/libvfio/vfio_pci_device.h     |  10 ++
 tools/testing/selftests/vfio/lib/libvfio.mk   |   1 +
 tools/testing/selftests/vfio/lib/procfs.c     |  91 +++++++++++++
 tools/testing/selftests/vfio/lib/sysfs.c      |  44 ++++++
 .../selftests/vfio/lib/vfio_pci_device.c      | 127 ++++++++++++++++++
 .../selftests/vfio/vfio_pci_device_test.c     |  63 +++++++++
 9 files changed, 355 insertions(+)
 create mode 100644 tools/testing/selftests/vfio/lib/include/libvfio/procfs.h
 create mode 100644 tools/testing/selftests/vfio/lib/procfs.c


base-commit: f920bde87fe6c62b993e72e9a1eeb4cff7cf4268
-- 
2.98.0.rc2.307.g244b56dba8-goog

