Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.120.2.186
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929176;
	b=hpEW2WW7oO0NM6gwkP0VS7zO7cOyVlmgBn3aFMk3NQAVeI7AXKM/mDnInkhqYrkfIvAU
	 8axGMdCnZwFUk3Z4OesuHXYmwAcy2g+990pnE28Oa9HgHw8wVlCh1T7Bt7QvOpPuRj5Z5
	 HjetAyooKsW5ykV3u7/RFRcDvEAOp/+bEaNInDEMSaMzJcn6DNSrp3f4XZjqZI575wscN
	 UgSDb9SYe0BRHl4vfmo397zGnKYCdPX8EyOLrUS7NWlBr42xoHB/6lNmZYdXfJOmoj4jZ
	 mXujOnKjaNK6ApKgxugMM0jrB5/QeOIJL4TqQyXvtnVbX/a0r9XCAffvwRi9iIifbSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929176;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=xUKfNlBlTp7nybpNfvUchuba0EM/WpUilD9m/7+uKGY=;
	b=YgbUl7a6/GkMg/rnr++Owi+p9u3MPstcq6D4Ei2S3RkA8bPyJ7jTPePjbcmcrOuC3W/k
	 Y0dCyxf5Qw1cJiF6NYQiKjdgYVm5I2fb9Z1QhvRCD7zvijXJ5d5yR6IkfRJU7kQrGU08P
	 CLcx03TzoXdQG5PYcRfcrTDvDdAYmNEYfJ2MM+bYNRitwpbjCai9s38jRtB/F0dK0ORKT
	 +FvbHAWCeNfi2SOis9fxq1FKfPRH6BXOBOvkcpwPkeIurQzAMPhrx0+7I5WiEGp3lx0Yp
	 gf7By6SH5slg47bMf4GY7glWRsvL1eSIhCpqxanFkrBV6jIdlGdAktET+L6e/MfnxiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sjtu.edu.cn;
	spf=pass smtp.mailfrom=sjtu.edu.cn;
	dkim=pass header.d=sjtu.edu.cn header.i=@sjtu.edu.cn header.a=rsa-sha256 header.s=default header.b="bma+f/uL";
	arc=none smtp.remote-ip=202.120.2.186
Received: from smtp186.sjtu.edu.cn (smtp186.sjtu.edu.cn [202.120.2.186])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5916606A333
	for <kvm@vger.kernel.org>; Tue, 22 Dec 2026 08:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5916606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sjtu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sjtu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sjtu.edu.cn header.i=@sjtu.edu.cn header.a=rsa-sha256 header.s=default header.b=bma+f/uL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=sjtu.edu.cn;
	s=default; t=1797929165;
	bh=d88Fot6LqhUTfvTx7Krs4VROumnv+NTF8SrNhajl8pI=;
	h=From:To:Cc:Subject:Date;
	b=bma+f/uLal34L8V0boNl4uB9zMvETtXPlfHj2AfBZm3VsjGEWbJvHt47MzR4R7Uxe
	 MX4u5YetM8yZyGfW5m+IJykL1VZ2K7FpCdlqa9di1MA43yvcyoLuzeRBdy2N7ztJbM
	 fE5ZFKpZykrC8RXK5rvFG1i4bVXQ2lJGmp+xIZdDilVwxDkJzpBMN9YG15Rqks11Ad
	 jx0e6NdgYEiNHaZgscf2e0c8mHerVO1mH/wYsEJhTQOvp586hv9qSttYy//2P3/Mzn
	 5Ufdc487niGXI6ckpCWF6DeQSOIojUg8OdJg0psue6EMjtQSsMU8s3avrM7FOgechV
	 rJ83j8zH2HPhg==
Received: from proxy188.sjtu.edu.cn (smtp188.sjtu.edu.cn [202.120.2.188])
	by smtp186.sjtu.edu.cn (Postfix) with ESMTPS id 472F72FF5A3;
	Tue, 22 Dec 2026 08:46:05 +0000 (UTC)
Received: from mshou-H610M-K-DDR4.. (unknown [202.120.40.100])
	by proxy188.sjtu.edu.cn (Postfix) with ESMTPSA id A55BA143587;
	Tue, 22 Dec 2026 16:46:03 +0800 (CST)
From: Muliang Shou <muliang.shou@sjtu.edu.cn>
To: qemu-devel@nongnu.org
Cc: kvm@vger.kernel.org,
	pbonzini@redhat.com,
	mtosatti@redhat.com,
	richard.henderson@linaro.org,
	mst@redhat.com,
	david@kernel.org,
	imammedo@redhat.com,
	cohuck@redhat.com,
	philmd@oss.qualcomm.com,
	zhao1.liu@intel.com,
	marcandre.lureau@redhat.com,
	berrange@redhat.com,
	pierrick.bouvier@oss.qualcomm.com,
	alex.bennee@linaro.org,
	liulingling@sjtu.edu.cn
Subject: [RFC PATCH 0/4] GiantVM based on shared memory
Date: Tue, 22 Dec 2026 16:45:54 +0800
Message-ID: <20261222084558.1329887-1-muliang.shou@sjtu.edu.cn>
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

From: "muliang.shou" <muliang.shou@sjtu.edu.cn>

GiantVM is a many-to-one virtualization framework built atop QEMU/KVM.

Many-to-one virtualization aims to aggregate commodity servers into one
logical machine while preserving the standard VM abstraction based on
Distributed Shared Memory (DSM) as pioneered by Prof. Kai Li back in 1986.

As modern AI, big-data, and scientific workloads crave VMs whose CPU and
memory demands exceed the capacity of a single physical server, the old
dilemma strikes back. Scaling-up is increasingly costly due to diminishing
returns, especially the memory wall, while scale-out clusters often require
application refactoring and introduce message-passing overhead.

GiantVM is our attempt to answer the following question: if a leopard can't
change its spot, can we strike a balance between scaling-out and scaling-up
to draw on the best of both worlds?

We feel confident to propose our solution that aggregates multiple
physical hosts into a single virtual machine while keeping the guest OS
and applications unmodified.

1. Key benefits
===================

The architecture provides several key benefits for memory-intensive
services and HPC applications:
-- Simplified programming model. GiantVM provides a shared-memory
abstraction, so
developers can access shared data almost like local memory.
-- Higher resource utilization and scalable memory capacity.
-- Transparent data sharing and migration.
-- Integration with RDMA, CXL, UnifiedBus, and other modern high-speed
interconnects for more performance optimization (Under active development;
see Roadmap section).

2. Architecture
===============
+---------------------------------------------------------------------+
|                       Guest OS (four-vCPU example)                  |
+--------------+---------------------------------------+--------------+
               |                                       |
+--------------+--------------+         +--------------+--------------+
|          QEMU (BSP)         |         |          QEMU (AP)          |
| +-------------------------+ |         | +-------------------------+ |
| |    Local vCPUs: 0-1     | |         | |    Placeholders: 0-1    | |
| |    Placeholders: 2-3    | |         | |    Local vCPUs: 2-3     | |
| +-------------------------+ |         | +-------------------------+ |
| |       GVM router        | |         | |       GVM router        | |
| +-------------------------+ |         | +-------------------------+ |
+--------------+--------------+         +--------------+--------------+
               |                                       |
+--------------+--------------+         +--------------+--------------+
|           Host OS           |         |           Host OS           |
+-----------------------------+         +-----------------------------+
|           hardware          |         |           hardware          |
+-----------------------------+         +-----------------------------+

This series provides the foundational support for the coordination across
QEMU instances needed for the GiantVM shared-memory setup.

It divides the guest's vCPUs between the instances while retaining the
complete CPU topology in each. Both instances map the same guest RAM,
enabling the vCPUs to access the shared memory.

The series also introduces a router to forward I/O requests and interrupts
between the two instances, which allows existing QEMU device models serve 
vCPUs on either side.

3. Implementation
=================
This series makes the following changes:

  - Adds -local-cpu to select the vCPUs to run locally and retains
    placeholders for remote vCPUs in the guest CPU topology.
  - Adds -shm-path to specify a shared backing file for guest RAM.
  - Introduces the GVM router to forward I/O requests and interrupts across
    nodes.

Forwarding interprocessor interrupts (IPIs) requires cooperation from KVM.
With kernel-irqchip=split, the I/O APIC is emulated by QEMU while the local
APIC (LAPIC) is left for KVM. A companion KVM extension reports selected
LAPIC writes to QEMU so the router can forward IPIs without moving LAPIC
emulation into userspace. This avoids reintroducing a mode removed in 
QEMU 8.0 for x86 KVM as well as the potential overhead.

4. Patch Layout
===============
  01: Build option, shared guest RAM, and vCPU partition configuration
  02: Local vCPU execution and synchronization of remote vCPU placeholders
  03: KVM interrupt forwarding ABI definitions in linux-headers
  04: GVM router for device I/O and interrupt forwarding with
      kernel-irqchip=split

GiantVM support is disabled by default. To build QEMU with GiantVM support,
pass --enable-gvm to configure.

5. Performance Data
===================
CoreMark was run on VMs configured with different vCPU counts to compare
the GiantVM shared-memory setup with a regular VM baseline.  Each VM was
configured with 64 GiB of memory, and the tested vCPU counts were 4, 8,
16, 32, 64, 72, and 128.  The reported values are CoreMark scores, where
higher is better.

  Cores  GVM score  GVM speedup  VM score  VM speedup  GVM/VM
  4      98783      1.00x        101032    1.00x       97.77%
  8      205642     2.08x        210817    2.09x       97.55%
  16     390974     3.96x        400500    3.96x       97.62%
  32     744099     7.53x        800328    7.92x       92.97%
  64     1477804    14.96x       1629535   16.13x      90.69%
  72     1511546    15.30x       1810068   17.92x      83.51%
  128    2531447    25.63x       2556548   25.30x      99.02%

Across these CoreMark runs, the GiantVM shared-memory configuration
achieved 83.51% to 99.02% of the regular VM score. Relative to its
4-core result, GiantVM scaled to 25.63x at 128 cores, while the regular
VM scaled to 25.30x.

6. Scope
========
Thanks for your interest in our humble project!

We wish to publish a functional core architecture and gather initial
feedback on the high-level design and overall approach in this Request
for Comments(RFC) submission. Specific implementation and optimization
details are curated in our GitHub repo on a rolling basis.

The patch represents a foundational framework for GiantVM support. It
provides a basic infrastructure and rudimentary resource sharing
mechanisms. We welcome the community to leverage this initial groundwork
and build solutions on their own. Advanced features such as DSM memory
management and software coherence framework is planned for future work.

Community testing and feedback on various hardware setup,
configurations, and workloads would be greatly appreciated!

Our RFC on the kernel email list can be found here (w/ KVM modifications):
https://lore.kernel.org/all/20260605100031.834938-1-muliang.shou@sjtu.edu.cn/T/>

We also curate a try-out patch with ready-made images. See README at:
https://github.com/GiantVM/GVM-kernel

7. Roadmap
==============
Future GiantVM work includes the following items:

  - GiantVM over TCP.  This implementation is not
    included in this submission, but is available in the GiantVM QEMU and
    kernel repositories.

Link: https://github.com/GiantVM/GVM-qemu
Link: https://github.com/GiantVM/GVM-kernel

  - RDMA support, completed and coming soon.
  - CXL support, completed and coming soon.
  - Huawei UnifiedBus support, completed and under testing.
  - ARM architecture support, completed and coming soon.
  - RISC-V support, completed and submitted a PR to RVCK recently.

Link: https://github.com/RVCK-Project/rvck/pull/571

8. Project References
=====================
[General Info]
  Organization: Trusted Cloud Group, Institute of Scalable Computing,
                Shanghai Jiao Tong University
  Website:
Link: https://giantvm.github.io/
  Repository:
Link: https://github.com/GiantVM

[Publications]
  - Xingguo Jia, Jin Zhang, Boshi Yu, Xingyue Qian, Zhengwei Qi,
    Haibing Guan:
    "GiantVM: A Novel Distributed Hypervisor for Resource Aggregation with
    DSM-aware Optimizations." ACM Trans. Archit. Code Optim. 19(2):
    20:1-20:27 (2022).
  - Jin Zhang, Zhuocheng Ding, Yubin Chen, Xingguo Jia, Boshi Yu,
    Zhengwei Qi, Haibing Guan: "GiantVM: a type-II hypervisor implementing
    many-to-one virtualization." VEE 2020: 30-44.

[KVM Forum Presentations]
  - KVM Forum 2025: "GiantVM: A Many-to-one Virtualization System Built
    Atop the QEMU/KVM Hypervisor"
Link: https://pretalx.com/kvm-forum-2025/talk/MDGYZG/
  - KVM Forum 2018: "Distributed QEMU" by Yubin Chen & Zhuocheng Ding
    (Video)
Link: https://www.youtube.com/watch?v=GprmhYU1M8Q

[Citations]
  - Kai Li: "Shared virtual memory on loosely coupled multiprocessors."
  PhD Dissertation, Yale University, 1986.

9. Acknowledgments
===================
This work builds on a multi-year research and engineering effort.  We thank
the following contributors for their work across different phases of the
project:

[Initial Project Development - Linux 4.19 era]
  Ding Zhuocheng <tcbbd@sjtu.edu.cn>
  Chen Yubin <binsschen@sjtu.edu.cn>
  Zhang Jin <jzhang3002@sjtu.edu.cn>
  Wang Yun <yunwang94@sjtu.edu.cn>
  Ma Jiacheng <jiacheng.ma@amd.com>
  Yu Boshi <201608ybs@sjtu.edu.cn>
  Jia Xingguo <jiaxg1998@sjtu.edu.cn>
  Chen Weiye <vorringer@sjtu.edu.cn>
  Wu Chenggang <wuchenggang@sjtu.edu.cn>
  Xiang Yuxin <xiangyuxin@sjtu.edu.cn>

[Modernization, Upstream Development, and Active Maintenance]
  Xiong Tianlei <qmyyxtl@sjtu.edu.cn>
  Xu Kailiang <xukl2019@sjtu.edu.cn>
  Xue Songtao <xxxlhhxz@sjtu.edu.cn>
  Shou Muliang <muliang.shou@sjtu.edu.cn>
  Han Fengze <adoniswhite926@gmail.com>
  Ren Luobin <renluobin0257@gmail.com>
  Liu Lingling <liulingling@sjtu.edu.com>

Muliang Shou (4):
  gvm: add shared memory and vCPU partitioning support
  kvm: support partitioned vCPU execution for GVM
  linux-headers: add GVM interrupt forwarding ABI
  gvm: add cross-node I/O and interrupt forwarding

 MAINTAINERS                   |   9 +
 accel/kvm/kvm-accel-ops.c     |  11 +
 accel/kvm/kvm-all.c           |  61 +++
 backends/hostmem-ram.c        |  19 +
 gvm-router.c                  | 993 ++++++++++++++++++++++++++++++++++
 gvm-router.h                  |  38 ++
 hw/i386/kvm/clock.c           |  26 +
 hw/i386/vapic.c               |  17 +
 hw/intc/ioapic.c              |  12 +
 include/hw/core/boards.h      |  11 +
 include/system/gvm.h          |  43 ++
 linux-headers/linux/kvm.h     |  48 ++
 meson.build                   |  17 +
 meson_options.txt             |   3 +
 qemu-options.hx               |  23 +
 scripts/meson-buildoptions.sh |   3 +
 system/cpus.c                 |  30 +
 system/gvm.c                  | 194 +++++++
 system/runstate.c             |  38 ++
 system/vl.c                   |  32 ++
 target/i386/kvm/kvm.c         |  26 +
 21 files changed, 1654 insertions(+)
 create mode 100644 gvm-router.c
 create mode 100644 gvm-router.h
 create mode 100644 include/system/gvm.h
 create mode 100644 system/gvm.c

-- 
2.43.0

