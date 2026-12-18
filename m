Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797634967;
	b=GCQ7La3bANdwuiYgx5my7V9LHyYLQmpNSL1lWnWaZpZV1r1wd8zeJgD4DCIPieBPfulw
	 flEZqqBCudphOMD0PJ79tC6+xXvXT9ksRsJKP6yIS2N/9c+E/4J+EvRiY4PNwOXRs4cCa
	 lOHru8/Y2GhU5h/PvhHI5owiMH7oeuXs9LIaF9O2dcAuYBCny1B5GiSmhEeyIo7oXFMV3
	 Ih3/10oc134cdUR+wUhY2mc/iwC8ZZJCWg//7ESakIM0vzZ147FAHkTXC9rcEgpCYAbPT
	 XNSSagTXm0zwq0E5w8+lPou0CS0tjEj0Fe9+/9kacSA3UX5SFmU6mqWHfmLo83eD/Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634967;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=XdOZTj6Bb4/W+mj5KAfLHjZLUOFBJeG8ave0fxCa9mQ=;
	b=3wnGBVNIf+HUekpyKmcT9UWbgBi8Un3jpEiSEDoJuqwB9PhNPwn9zax1DaNVLJ+XSc5X
	 8/78N+TuB6LpCGGIdhE6VgdpbL6SlzjN2bm3mU0HDXbcsWZrQOqfLoZuILlMHrxyWmZCV
	 8jv72Ed/qS+//rL6vQCBIW+uSRVOBP1l/378c+C3H0TuxUNpmIOkmBiuWIDtDpaw1nDqp
	 Sr8Oa2SVRmc1g/02kf3slRjDqNN21ev3eZY36PpMezQ2Z6/RN2Ljww8EDMXeKoS6l7V+Y
	 ZmHJdanDGboso/XblC5r3E3Ewi0QxRnF/6SGU5dB8NBd7i6QLpqPw/UGP8M5y9/OezA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=GhdkNBlf;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BhUvpxYR;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9673B606A32E
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 23:02:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9673B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=GhdkNBlf;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BhUvpxYR
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 8EA977A00BD
	for <kvm@vger.kernel.org>; Fri, 18 Dec 2026 18:02:45 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Fri, 18 Dec 2026 18:02:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm3; t=1797634964; x=1797721364; bh=Xd
	OZTj6Bb4/W+mj5KAfLHjZLUOFBJeG8ave0fxCa9mQ=; b=GhdkNBlfmckZXszo8N
	bdm8HrPXPk5+2YzqLdrDDue6a7WDoin3q9oW+bAgPewXJrO4eBsO0acAGKmOFw0G
	Uoacf0CXExqpoho3OuaKZdFhxHk9MVnIlXvmGURnEDfrWdPmZh5mQlLZCH/F/vnE
	Dycm5kdpET0jar7GPAeN5pgATZWep6iFtlWhB9TXZz15oXghGLZTOgJYHsBX98po
	0k0mm1UfTp6a+EXRyY0UblizEdRTKehbYUBamoKT9gYWUfndjP/gmel2GG21NHEq
	dDLZ7pag6NKYcomsWeyyJ5Rpm2T8SCCpgoJXfVkZx1wvO2s8I099eOWEc/nCGaFy
	KBQA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797634964; x=1797721364; bh=XdOZTj6Bb4/W+mj5KAfLHjZLUOFB
	JeG8ave0fxCa9mQ=; b=BhUvpxYRdi7O4bDs1HRdYD7vmJZxQAntDZ9FRAUWIVis
	WzieSzmEZsJ7Oa4j/SwwTMWX5udzlrNgFS97IceOUmkw5G8zS6MeLHAOJuZXR5Ym
	LVp1igvZ/NHXQTWVetIXjfNQWlutGdZFPbKlAvuWBabpNka+jg6AEKO3i6Rdyo4r
	iQ7P3xRMeHhaM03yZkotb+MdZ7cvA9oe+n7ea+NAbCiWmNwPfFFFi2/sXBUQcjiB
	lXTMWquLpTyxjH81WxGOmAgnA8hxe7Fr2a/FRwP1PpAUl3gxBSv1AdjTpl/KSzBH
	de7Mk8wbZIRu99dJyilofB+lZbRNsl6tJ06kxVorHw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797634964; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+; rt=PGt2bUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:betZh0/jywFTWUOy6Ll5Ic3gjWqvYeGYHR4QIfjm5oe9eKy
	jZSC1eoHphs+nTTfEw8zhq5d1J9DA4Wg9jzqej/tM8ESEz/BNSF4NMl5yF5kBmYG
	bsJSsKPq1LF0YAiKLC5xGpx3CvPAL8UCGlaWDVaBQECTwwzLy7rA8BMyDoiC5P1u
	J+3dgLLVzXuCkw1WbSU0sSGnsiF/jTCCFKkzBZCZd8rjvkdgFV6/50Wrw1l8kDln
	PlyaDMd+GL6o8xh3fKphRC6+CvJQZivjW+OZL3K2JAqqiHEcn5ci/lPsEMHVQ4Na
	55CSfwkEt5qgy+HHHimRHBGTivHCP3ocH2Ufs5Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:Y9i8LVsAOJkmCL71q2kxhNeagiipZpgQBgUVtSTopJ4=:ocsMY+e4OCrJOIIY+z+LhFvEj7EFfXxR/XWN5TdJ22M=;
X-ME-Sender: <xms:lLslayqG1gLfpGiSo7xGU6Eo1oGxaZMVPjmhbCmm-1q_A42p8V07pA>
    <xme:lLsla-fpuOUMoAtRRvlR8tZGbiGvXyac8ojm82-R_zg8Ird_am32rDA6XT-T0AFAR
    brYceRZoCldov2u2o0dlqG6lscfK6VSoY-imwR3FRFX2pktsUwL5iE>
X-ME-Received: <xmr:lLslaxpXFpIo8AkuBApHHOYvrSX8UesH0j3NybpnrE7iw5eOSkVtTsgszyWRAw>
X-ME-Proxy-Cause: dmFkZTGpVZj6V3NPwk4nua1W8MnO1KCdswfbEU2USNk3hrbSlllOCYgxTHAptxA2oWARSl
    Bw5Kuxgv/ESETo87RopfHl6g3cBpcliYokN9WRfwhFizbnHc2xqBeXaNh5+PPUKtGMLOW7
    0qLWJbn6JQS8sYDCzhYf7gqwu6RrYt90nEz3TT5KDCJ4VogG3rYkFY6sAGesGDrAQxBqD5
    Ye2Ovkgnki6vflLElS5VVLkll1VWpJJJUNQWSjMtym3PdLGXk+WGkHPfzR4XpptXmrvxka
    yVlO657YUII5d/dLRJj+W8A5Vh6UspndoTsIBpjVoCoa1o2wj1oFUNq/9KLShVujgNZ+B9
    cvz6yA/QOhuYf1Kmfs0CLJwuG4unhGxGCjIzczd1DW+W+KPGpiXb2qylOg0WH6ffpZzniF
    ZSrpgi2cA3BbojVkh2BAuma7d3+i7pI4qd6zUfuYhds30DDlMzXAKlu5MxBtRcwOZ8E98X
    QFtUxeSRuGO11XJgkTZu8n8WbQ/Ys0MYEBYbeneM3ZeDoV2lxXXHMLyMmNueAKRtaUbuO0
    ibebuvXVTx4vH7/TOVJOlvt9Fv06TGh/778Q13/Q3AzF+n+MZNbM10cf2QqFVi1Jp2PgW9
    hyAkj0yV/EhmNVUaI27isN8wrqVtiZPRyI+oQMeg0nY3MfBq47oJgjyluV1Q
X-ME-Proxy: <xmx:lLsla_G_UmzhVZS7lIfJkY1o5pU5pNdL-1Aot4Nun_c7wzxiuaa68g>
    <xmx:lLslaxtTxe9u35A6wecKYQna_ezOJl1OXgakcPlHRpYAjBOqcHx2mQ>
    <xmx:lLslaxWLv4FjI_ulv6RhVV50KEOsbeWFGnxukrxWZKA8-o6GXu7cCA>
    <xmx:lLsla9Go8WXY7FIWQxJhhKmdHjvL48JBh8ayjXJeaH9Lad1R9HkZJQ>
    <xmx:lLsla_BBjpUgKe2CEomERfq4rH0RRRGjRd0Uaoy3b3teUBPKwM6QGS0N>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 18:02:43 -0500 (EST)
Date: Fri, 18 Dec 2026 16:02:42 -0700
From: Alex Williamson <alex@shazbot.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: alex@shazbot.org, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>
Subject: [GIT PULL] VFIO updates for v7.5-rc1
Message-ID: <20261218160242.7ecf0b20@shazbot.org>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

Hi Linus,

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://github.com/awilliam/linux-vfio.git tags/vfio-v7.5-rc1

for you to fetch changes up to f920bde87fe6c62b993e72e9a1eeb4cff7cf4268:

  vfio/pci: pass FAULT_FLAG_WRITE to vmf_insert_pfn_pmd/pud() (2026-12-16 09:37:43 -0700)

----------------------------------------------------------------
VFIO updates for v7.5-rc1

 - Teach vfio selftests to automatically detect available IOMMU modes
   and skip tests when IOMMU modes are not available.  Adopt feature in
   KVM irq_test selftest and help listing to report available IOMMU
   modes. (David Matlack)

 - Improve locking rigor around power state management, fixing a race
   between device close and SR-IOV enable.  Add vfio selftest to
   exercise race scenario and enhance SR-IOV selftests to gracefully
   skip when SR-IOV is not enabled. (David Matlack)

 - Drop the libuuid build dependency from vfio selftests, replaced with
   minimal implementation to better support cross-compiled sysroots.
   (Samiullah Khawaja)

 - Fix an error-path unwind precedence issue in the mlx5 variant driver.
   (Hungyu Lin)

 - Fix unsafe migration buffer and file position accesses outside of
   migf->lock in mlx5 and virtio variant drivers. (Qican Ma)

 - Protect the container composition with the group_lock across ioctl
   passthrough calls. (Jeff Barnes)

 - Fix missing detach_ioas ops wiring in cdx bus driver. (Ian Rogers)

 - Require a force option (-f) to unbind drivers in vfio selftest
   helpers and introduce a new helper that reports local hardware
   with vfio selftest driver support. (Josh Hilke)

 - Fix error path migration file leak in hisi_acc variant driver.
   (Haoxiang Li)

 - Harden iommu_unmap() usage, bounding iterations and unpin extents
   in vfio_iommu_replay() unwind and warning for incomplete operations
   during unmap, and map unwind.  Squelch potentially noisy warnings.
   (James Houghton)

 - Enhance vfio-pci-core to allow variant drivers to override the
   PCI BAR size, providing a common means to expose only a portion of
   the physical BAR.  Apply simplification to hisi_acc driver.
   (Simon Song)

 - Add per-BAR excluded range support to vfio-pci-core, including and
   generalizing MSI-X, to allow variant drivers to specify restricted
   access ranges to a PCI BAR. (Manish Honap)

 - Fix vfio-pci huge_fault handling to propagate the write flag to
   vmf_insert_pfn_{pmd,pud}(), avoiding an infinite write fault loop
   when the mapping starts read-only, such as after soft-dirty
   clearing. (Mina Almasry)

----------------------------------------------------------------
David Matlack (13):
      vfio: selftests: Automatically detect the IOMMU mode in iommu_init()
      vfio: selftests: Skip tests when the IOMMU mode is not available
      vfio: selftests: Print the IOMMU modes when a requested mode can't be used
      KVM: selftests: Use VFIO selftests library to pick IOMMU mode in irq_test
      KVM: selftests: List the IOMMU modes in irq_test's help output
      vfio/pci: Hold memory_lock for all calls to vfio_pci_set_power_state()
      vfio/pci: Annotate lockless accesses to vdev->sriov_active
      vfio: selftests: Add __sysfs_sriov_numvfs_set()
      vfio: selftests: Skip vfio_pci_sriov_uapi_test if SR-IOV can't be enabled
      vfio: selftests: Add vfio_pci_find_capability()
      vfio: selftests: Add sysfs_kernel_warn_count_get()
      vfio: selftests: Add helpers to print kernel warnings from /dev/kmsg
      vfio: selftests: Add test for device power state transitions

Haoxiang Li (1):
      vfio/hisilicon: Fix migration file leak on stop_copy failure

Hungyu Lin (1):
      vfio/mlx5: Fix an unwind issue in mlx5vf_add_pages()

Ian Rogers (1):
      vfio/cdx: Fix missing detach_ioas op

James Houghton (3):
      vfio/type1: Check iommu_unmap() return value in vfio_iommu_replay()
      vfio/type1: Warn on iommu_unmap() failure in vfio_unmap_unpin() and vfio_iommu_map()
      vfio/type1: Use WARN_ON_ONCE() instead of WARN_ON()

Jeff Barnes (1):
      vfio/container: hold group_lock across backend ioctl passthrough

Josh Hilke (2):
      vfio: selftests: Require -f in setup.sh to unbind a bound device
      vfio: selftests: Find devices that have VFIO selftest drivers

Manish Honap (9):
      vfio/virtio: Release vfio-pci-core state when legacy I/O setup fails
      vfio/pci: Destroy the mutexes when vfio_pci_core_init_dev() fails
      vfio/nvgrace-gpu: Return 0 for a successful resmem access
      vfio/pci: Refuse ioeventfds at an unaligned BAR offset
      vfio/pci: Pass the excluded range of vfio_pci_core_do_io_rw() as a range
      vfio/pci: Split the contiguous access out of vfio_pci_core_do_io_rw()
      vfio/pci: Take a list of excluded ranges in vfio_pci_core_do_io_rw()
      vfio/pci: Add per-BAR excluded ranges and put the MSI-X table on them
      vfio/pci: Refuse ioeventfds over write-excluded ranges

Mina Almasry (1):
      vfio/pci: pass FAULT_FLAG_WRITE to vmf_insert_pfn_pmd/pud()

Qican Ma (2):
      vfio/mlx5: Read the resume buffer pointers under migf->lock
      vfio/virtio: read migration buffers and f_pos under migf->lock

Samiullah Khawaja (1):
      vfio: selftests: Remove libuuid dependency

Simon Song (2):
      vfio/pci: let a variant driver report the size of a BAR
      hisi_acc_vfio_pci: report the size of BAR2 through get_bar_len()

 Documentation/driver-api/vfio-selftests.rst        |  25 +-
 drivers/vfio/cdx/main.c                            |   1 +
 drivers/vfio/container.c                           |   3 +
 drivers/vfio/pci/hisilicon/hisi_acc_vfio_pci.c     | 131 ++-------
 drivers/vfio/pci/mlx5/cmd.c                        |   2 +-
 drivers/vfio/pci/mlx5/main.c                       |  17 +-
 drivers/vfio/pci/nvgrace-gpu/main.c                |   8 +-
 drivers/vfio/pci/vfio_pci_config.c                 |   7 +-
 drivers/vfio/pci/vfio_pci_core.c                   | 193 +++++++++++--
 drivers/vfio/pci/vfio_pci_dmabuf.c                 |   2 +-
 drivers/vfio/pci/vfio_pci_rdwr.c                   | 168 +++++++----
 drivers/vfio/pci/virtio/main.c                     |   6 +-
 drivers/vfio/pci/virtio/migrate.c                  |  13 +-
 drivers/vfio/vfio_iommu_type1.c                    |  57 ++--
 include/linux/vfio_pci_core.h                      |  44 ++-
 tools/testing/selftests/kvm/irq_test.c             |  32 +--
 tools/testing/selftests/vfio/Makefile              |   2 +
 tools/testing/selftests/vfio/lib/include/libvfio.h |   2 +
 .../selftests/vfio/lib/include/libvfio/iommu.h     |  43 ++-
 .../selftests/vfio/lib/include/libvfio/kmsg.h      |   8 +
 .../selftests/vfio/lib/include/libvfio/sysfs.h     |   2 +
 .../selftests/vfio/lib/include/libvfio/uuid.h      |  16 ++
 .../vfio/lib/include/libvfio/vfio_pci_device.h     |   2 +
 tools/testing/selftests/vfio/lib/iommu.c           | 139 ++++++++-
 tools/testing/selftests/vfio/lib/kmsg.c            | 134 +++++++++
 tools/testing/selftests/vfio/lib/libvfio.mk        |   4 +-
 tools/testing/selftests/vfio/lib/sysfs.c           |  66 ++++-
 tools/testing/selftests/vfio/lib/uuid.c            |  42 +++
 tools/testing/selftests/vfio/lib/vfio_pci_device.c |  38 ++-
 .../vfio/scripts/list_supported_devices.sh         | 310 +++++++++++++++++++++
 tools/testing/selftests/vfio/scripts/setup.sh      |  41 ++-
 .../selftests/vfio/vfio_dma_mapping_mmio_test.c    |   2 +
 .../testing/selftests/vfio/vfio_dma_mapping_test.c |   4 +
 .../selftests/vfio/vfio_iommufd_setup_test.c       |   2 +
 .../vfio/vfio_pci_device_init_perf_test.c          |   2 +
 .../testing/selftests/vfio/vfio_pci_device_test.c  |   8 +-
 .../testing/selftests/vfio/vfio_pci_driver_test.c  |   9 +-
 .../selftests/vfio/vfio_pci_power_state_test.c     | 256 +++++++++++++++++
 .../selftests/vfio/vfio_pci_sriov_uapi_test.c      |  12 +-
 39 files changed, 1548 insertions(+), 305 deletions(-)
 create mode 100644 tools/testing/selftests/vfio/lib/include/libvfio/kmsg.h
 create mode 100644 tools/testing/selftests/vfio/lib/include/libvfio/uuid.h
 create mode 100644 tools/testing/selftests/vfio/lib/kmsg.c
 create mode 100644 tools/testing/selftests/vfio/lib/uuid.c
 create mode 100755 tools/testing/selftests/vfio/scripts/list_supported_devices.sh
 create mode 100644 tools/testing/selftests/vfio/vfio_pci_power_state_test.c
