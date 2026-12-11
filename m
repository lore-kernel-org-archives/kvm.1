Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015651;
	b=yb+hSKYzQtUI2alIQrMAetIiryE1fEnylP7kwu3uKxtbwn7GUKN1i2QzBUmBEfBpM49e
	 +npnKthNs9+VaQWM1kCrOvxaswZOzbdFdpU8BJ613PPMe9C3wxCb5GjMx/SADAZmGaCyi
	 v5+6H6uA231I9RqtFFQu9tDGPU4au+barTovKejIoI0T0DmZ5dr7k0c/nM3Jcq05sdnZZ
	 NmPHgK4R8akOC3G31NEcGKl+F3pRW4bu17vtUqHH5FrXDYa4ogSNlU0sNYt7LfXwruq9f
	 szkRbLNyNIg2+n2+QvqR9JVowCc+SXOrObQ8Cjk02U43/GSUAGXqgpx+ijCe+4i6wAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=NgKyobVX6x0HL9C6IYFZOAkh0NEKnjXINTSN2y6JtO0=;
	b=vB2cb9Y1WkLGkrcnVlNRGzViIvItPFaH/ngTw+ak4a7lWUuUuykF4NwGbfWkd8b9c1gg
	 5cRH6qzb8FBQzUYajGFvBHK0X00c+ES7zXjiq/1Lrfb0OZ1slADx/UFWphYKxiMrArlRB
	 bPotcskpyq32mSGruvDXh8scxe6sD+CCl1GzE5mfyTelG28UHg2IWlPcKPein540Uxfri
	 8A1LaK2eRE34Ie0Yn1cQ3O5Wz3Ob2g0CsO7ilg83CdXQgIkJhZLxbSDm7M+vFRE7LfB6/
	 INGsonv10lFUTsZvpyZ4qkpx9JNd+0C79iSBbNavA6O8SRv8sR+u36erHJKojHW9NjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PicyoWMH;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44249606A325
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 19:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44249606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PicyoWMH
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a0f79047so1064588eec.1
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 11:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015650; x=1797620450; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NgKyobVX6x0HL9C6IYFZOAkh0NEKnjXINTSN2y6JtO0=;
        b=PicyoWMHEYCGT9+ACJ0spbiaUYdwqvMbFYxFNxIkUzBKSVPZSehzHKqGrVL8YrI4mW
         fx6LJTBi/6mATZ4izxFSDFW0hOikpzE7hv0mfCUBIG1RMlipksEX1cKj8cQdeBHg8N2h
         OKSRH86Zs2GhP90M8BuIssrRRriuIikwxmR3u2UcpOTJUn+dz9HHcvwknLO45+IMkczI
         +BH03thdkir0FKVq1w0iarvt3DMlWbwWL69dKFqP1/8j2EzW8JZfftQutpKKiJtJn1ey
         KQMxbNAv67Q+5R+bcCIfhWLJjIdph8e3RyCNH5efDionKCtchpxjIK8GmMnPrXSmDRys
         sk+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015650; x=1797620450;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NgKyobVX6x0HL9C6IYFZOAkh0NEKnjXINTSN2y6JtO0=;
        b=PFDi6X5bdR4ZRYvWEVQWVuJIfHCc0n/gbHtEFmsdKHMBxmtbU+kneINpl4VgEsKSw+
         giu5Ui6GUXK7/XtKhOHEBOiFCA9wTm60MASeG8HvotGFRCbqUtMPZuedXuwIGCv/Puj4
         l25M+UhbkhN/XObabzzy6uU68XFg0fnquA8GZrZHz6W5OtsWWpttr6xv0wM53O3U2bn6
         eb27TONUvha6dFsa/5oQY40+pnZoBysbomnHaciZTLQgpkLeV9QLoIESeIKpz+cGzISA
         lXQgwXGPvt1OVfEZxj3My9G8Oyu4rAX2Yjb3Q4lrIsCYzyWEoJRiuvlh/nQHzQuu0ich
         6cHQ==
X-Forwarded-Encrypted: i=1; AL+hErHqE//u+bxIBmwHEayNrbZR6OwlN8MdLXRZxJ87HdksRq6n/Yl/8oeOpEcDV+m38JcDEB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpqgonmelH/SKTLdEWsTb6x6SrUH7wgqvOSW5AQO+kTlm0ozAY
	U+0cT67wY3/ynWUji30Orkwya/Slmu/k8pjWE/0z+zm3H0Stm1ub3bUtOOnCQqgNaheL06MleSt
	itLyrs/37GckcYdCJbaxdD83u2A==
X-Received: from dlgw2-n1.prod.google.com ([2002:a05:701a:cc82:10b0:19a:9ffd:b30e])
 (user=almasrymina job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:6d03:b0:387:5b70:dd40 with SMTP id 5a478bee46e88-389e36219ccmr3299674eec.15.1797015649970;
 Fri, 11 Dec 2026 11:00:49 -0800 (PST)
Date: Fri, 11 Dec 2026 19:00:46 +0000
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
Message-ID: <20261211190049.1029532-1-almasrymina@google.com>
Subject: [PATCH v4 0/3] vfio/pci: fix huge_fault write handling and add selftest
From: Mina Almasry <almasrymina@google.com>
To: Alex Williamson <alex@shazbot.org>, Peter Xu <peterx@redhat.com>, 
	Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Cc: Mina Almasry <almasrymina@google.com>, David Matlack <dmatlack@google.com>, 
	Shuah Khan <shuah@kernel.org>, James Houghton <jthoughton@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Raghavendra Rao Ananta <rananta@google.com>, Simon Song <xinmengs@nvidia.com>
Content-Type: text/plain; charset="UTF-8"

Fix vfio_pci_vmf_insert_pfn() passing write=false to
vmf_insert_pfn_pmd() and vmf_insert_pfn_pud(), which causes an infinite
write page-fault loop when vma->vm_page_prot starts read-only (such as
after soft-dirty clearing via /proc/<pid>/clear_refs in CRIU or live
migration), and add a companion VFIO PCI selftest covering both
read-then-write upgrade and initial write faults after clear_refs.

Changes in v4:
- Rebase onto latest vfio/next (1b9f56d5675f).
- Patch 1/3: Clarify arm64 without hardware DBM impact in commit log
  (avoids an extra minor fault rather than livelocking); collect
  Reviewed-by from James Houghton; no code changes.
- Patch 2/3: Validate in vfio_pci_find_mem_bar() that the matched BAR is
  actually backed by memory via complementary pattern write/read-back
  while temporarily enabling and restoring PCI_COMMAND_MEMORY, per Alex
  Williamson and David Matlack.
- Patch 3/3: Check /proc/self/smaps on the BAR VMA for "sd" in VmFlags
  (present before clear_refs and cleared afterward) instead of checking
  clear_refs write() for -EINVAL, preventing false passes when
  CONFIG_MEM_SOFT_DIRTY is disabled, per Alex Williamson. Also read
  runtime hpage_pmd_size from sysfs and check THPeligible in smaps, and
  verify write/read-back of inverted and restored values on both
  sub-tests.
- Drop David Matlack's Reviewed-by tags on Patches 2/3 and 3/3 due to
  the v4 changes.
- Link to v3: https://lore.kernel.org/kvm/20261102230445.3993629-1-almasrymina@google.com/

Changes in v3:
- Add Patch 2/3 introducing vfio_pci_find_mem_bar() in libvfio to locate
  a memory-backed BAR (or range within a BAR) from a table of known
  devices (starting with QEMU's pci-testdev 1b36:0005 BAR 2), per David
  Matlack.
- Update Patch 3/3 (bar_write_fault_after_clear_refs) to require a known
  memory-backed BAR >= SZ_2M via vfio_pci_find_mem_bar(), zap BAR
  mappings via PCI_COMMAND_MEMORY before both sub-tests instead of
  re-mmapping (addressing both David Matlack's and Sashiko's feedback),
  and leave PCI_COMMAND_MEMORY enabled afterward.
- Link to v2: https://lore.kernel.org/all/20261101062049.998160-1-almasrymina@google.com/

Changes in v2:
- Expand Patch 1/2 commit log with practical trigger scenarios (CRIU /
  clear_refs soft-dirty clearing) for stable backport evaluation, per
  Alex Williamson.
- Drop the Assisted-by tag from Patch 1/2.
- Add Patch 2/2 selftest in vfio_pci_device_test
  (bar_write_fault_after_clear_refs), as suggested by Alex Williamson.
- Link to v1: https://lore.kernel.org/all/20261024015540.538758-1-almasrymina@google.com/

Mina Almasry (3):
  vfio/pci: pass FAULT_FLAG_WRITE to vmf_insert_pfn_pmd/pud()
  vfio: selftests: Add vfio_pci_find_mem_bar() helper
  vfio: selftests: Test BAR write faults after clear_refs

 drivers/vfio/pci/vfio_pci_core.c              |   6 +-
 .../lib/include/libvfio/vfio_pci_device.h     |  10 ++
 .../selftests/vfio/lib/vfio_pci_device.c      | 129 +++++++++++++++
 .../selftests/vfio/vfio_pci_device_test.c     | 152 ++++++++++++++++++
 4 files changed, 295 insertions(+), 2 deletions(-)


base-commit: 1b9f56d5675fb1118f75bdb6d0f58d2d3aefe5c0
-- 
2.56.1.987.g2ec0ab4260-goog

