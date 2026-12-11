Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797030941;
	b=gXU7d6ycADLWfQaeJTrzQrR0UwVL555dFbOqN5OxAm8V5prd9xM11W2IoL5q5GLs12Oa
	 NrlJluJplMRISwG0ziXnolk3CL6fEAbeLWpbYY5Y7sBGBNlZsq2SyieIY2PQHc4nftRHj
	 tVfDzcIPpExZipEsuT7CPoWLTDPOiABgF9ViHmU76J3uHiJvav4LxL++cXd29HA3LDmQ0
	 HNPwqPwQSFMZRSvudIxE1kCKWkqEj2wodcUfjqa8sfXXWw7474ifPQ+bW3ClRyitnAouw
	 4GAcvzh+GvGEq7Q3OYCfqefGK5Bfyy7j3uWY7HGDplc3Orh3BXEP2e3DM0LcIZbo9ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797030941;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:Content-Type:Content-Transfer-Encoding:X-Bugzilla-URL:
	 Auto-Submitted:MIME-Version;
	bh=2rhWfcm+6mXYE2zjpvMRcfjmcvLiIRTqqi2RwlHvgdk=;
	b=Onwe9MxQspbBVOczHPOnzGaVUuqNnO+cucwQArbndtWLmyL0lD81EjkoH6MpxFK2kcne
	 DMfRUrWQGp2VGP8/3iH3FaA6N1dN/zB/6nmjEzlhGkiIFrBB06xi7yqn45Vx9mbNijKdt
	 Wm5LlHD8QwJ3x52m+QjTI41AZVE1gh04t8IoEnntnQbZFPFCN5EspnCRmx5RV+SZgYmDk
	 5YmXSh8GWsUEJet2lE2EiK0af+xcqgik0ZKyw1YINddgFrU/0gFR6qngFiKOWWhkYeEdh
	 rnFgegXONykf1VX0Xx/KPVumCIEcA1AWbJyLD7kunCbAKScHR27hM6AyDfpfWekkgLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LotSLSCZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD63606A31A
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 23:15:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LotSLSCZ
Received: by smtp.kernel.org (Postfix) with ESMTPS id 6A9491F01568
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 23:15:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797030941;
	bh=2rhWfcm+6mXYE2zjpvMRcfjmcvLiIRTqqi2RwlHvgdk=;
	h=From:To:Subject:Date;
	b=LotSLSCZsKx/8zQBr/U1Tx4Pk5JYZd5ksXM+aH8TPPablgGDIYWQtLf02VMXb+rTG
	 +03mo/CM8OgqgcZNIzJI5tr2smEdetHlDn6yrn3SJgbPwjrToz5WxMjWX5ogOXO4hv
	 oM4SBLt45Zok01YRbDL7dPsa2s191gHmxKTstCoxu70evNQOH/oy3xsNudKPIRPciH
	 oljZ25Z94eq4lzpMNBqTy+ex2tLbsYHoJ6dBsiLT5FSy3UTip5L7gro8GVydBGvvjZ
	 yVgKdSFe92gOYS3cMU2mPSUzTWSUK356sS/aV1ImYAg8ArR4xwKzHyAS3/EAN/1wqz
	 QMZygkWv4h3Hw==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 5D918240040D; Fri, 11 Dec 2026 23:15:41 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: kvm@vger.kernel.org
Subject: [Bug 222414] New: KVM: async_pf_execute() unconditionally passes
 FOLL_WRITE on guest read faults, breaking MAP_PRIVATE CoW and dirtying
 MAP_SHARED/reflink pages
Date: Fri, 11 Dec 2026 23:15:41 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: new
X-Bugzilla-Watch-Reason: AssignedTo virtualization_kvm@kernel-bugs.osdl.org
X-Bugzilla-Product: Virtualization
X-Bugzilla-Component: kvm
X-Bugzilla-Version: unspecified
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: zyr_ms@outlook.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: virtualization_kvm@kernel-bugs.osdl.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: bug_id short_desc product version rep_platform
 op_sys bug_status bug_severity priority component assigned_to reporter
 cf_regression attachments.created
Message-ID: <bug-222414-28872@https.bugzilla.kernel.org/>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Bugzilla-URL: https://bugzilla.kernel.org/
Auto-Submitted: auto-generated
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

https://bugzilla.kernel.org/show_bug.cgi?id=3D222414

            Bug ID: 222414
           Summary: KVM: async_pf_execute() unconditionally passes
                    FOLL_WRITE on guest read faults, breaking MAP_PRIVATE
                    CoW and dirtying MAP_SHARED/reflink pages
           Product: Virtualization
           Version: unspecified
          Hardware: All
                OS: Linux
            Status: NEW
          Severity: normal
          Priority: P3
         Component: kvm
          Assignee: virtualization_kvm@kernel-bugs.osdl.org
          Reporter: zyr_ms@outlook.com
        Regression: No

Created attachment 311731
  --> https://bugzilla.kernel.org/attachment.cgi?id=3D311731&action=3Dedit
Standalone /dev/kvm reproducer demonstrating FOLL_WRITE on cold read async =
#PF

Overview
=3D=3D=3D=3D=3D=3D=3D=3D
In virt/kvm/async_pf.c, async_pf_execute() unconditionally passes FOLL_WRITE
to get_user_pages_remote():

    get_user_pages_remote(mm, addr, 1, FOLL_WRITE, NULL, &locked);

This happens even when the guest page fault that triggered KVM_PFN_ERR_NEED=
S_IO
was a pure read.

The synchronous fault path has respected the access type since commit
612819c3c6e6 ("KVM: propagate fault r/w information to gup(), allow read-on=
ly
memory"): read faults perform a read-only gup() and only map the SPTE writa=
ble
if the host PTE is already writable (via get_user_page_fast_only(FOLL_WRITE)
in hva_to_pfn_slow()). However, the async #PF worker introduced by commit
af585b921e5d ("KVM: Halt vcpu if page it tries to access is swapped out") w=
as
never updated to record or honor the read/write intent.

Verified still present in:
- torvalds/linux master: 4ec72f133408 ("Linux 7.4-rc6")
- kvm-x86/linux next:    f03e9a4f0579 (v7.4-rc5 base)
- Reproduced live on Ubuntu 7.0.0-44-generic (x86_64, AMD NPT/TDP MMU) and
  nested kvm-x86/next (v7.4-rc5).


Impact
=3D=3D=3D=3D=3D=3D
Whether a cold guest read mutates the host memory/file mapping depends on
whether KVM happens to handle the fault synchronously or via async #PF:

1. MAP_PRIVATE file-backed mappings (e.g. multiple VMs restoring guest RAM
   from a shared snapshot file):
   A pure guest read breaks CoW and replaces the shared page-cache page with
   a private, dirty anonymous copy (KPF_ANON=3D1, Anonymous: 4 kB,
   Private_Dirty: 4 kB).

2. MAP_SHARED file-backed mappings (e.g. virtio-pmem / DAX on reflinked
   btrfs or XFS images):
   A pure guest read invokes ->page_mkwrite() (e.g. btrfs_page_mkwrite()),
   dirties the page, updates file mtime/ctime, and causes writeback to
   unshare/split reflinked extents even though no bytes were modified.

3. Writable memslots backed by PROT_READ (non-VM_WRITE) VMAs:
   get_user_pages_remote(..., FOLL_WRITE, ...) fails immediately with -EFAU=
LT
   without performing I/O; the vCPU waits for the worker for nothing and
   falls back to a synchronous blocking read in kvm_arch_async_page_ready().
   (Note: KVM_MEM_READONLY memslots are not affected because
   kvm_vcpu_gfn_to_hva() rejects them before kvm_setup_async_pf().)


Reproducer & Observed Results
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D
Attached is a standalone single-file reproducer (repro_kvm_apf_foll_write.c)
that only uses /dev/kvm (no QEMU/VMM or disk image required).

The guest runs identical code with only the first byte changed (CLI vs STI):

    cli|sti ; nop ; mov $0x400000, %rax ; mov (%rax), %rbx ; out %al, $0x10

With IF=3D0 (CLI), kvm_can_do_async_pf() is false so KVM resolves the cold
file-backed page synchronously. With IF=3D1 (STI) and an in-kernel LAPIC, K=
VM
queues async_pf_execute() (artificial halt).

Build and run on a non-tmpfs directory (e.g. btrfs on /var/tmp for reflink):

    gcc -O2 -Wall -Wextra -o repro_kvm_apf_foll_write
repro_kvm_apf_foll_write.c
    sudo ./repro_kvm_apf_foll_write private  cli /var/tmp
    sudo ./repro_kvm_apf_foll_write private  sti /var/tmp
    sudo ./repro_kvm_apf_foll_write protread cli /var/tmp
    sudo ./repro_kvm_apf_foll_write protread sti /var/tmp
    sudo ./repro_kvm_apf_foll_write reflink  cli /var/tmp
    sudo ./repro_kvm_apf_foll_write reflink  sti /var/tmp

Observed on Linux 7.0.0-44-generic and kvm-x86/next f03e9a4f0579 (3/3 runs):

- private + CLI:
    KPF_ANON=3D0, Anonymous: 0 kB, Private_Dirty: 0 kB (shared page cache)
- private + STI:
    worker calls get_user_pages_remote(..., gup_flags=3D0x1) -> 1
    KPF_ANON=3D1, KPF_DIRTY=3D1, Anonymous: 4 kB, Private_Dirty: 4 kB (CoW =
broken)

- reflink + CLI:
    page clean, mtime unchanged, clone extent remains FIEMAP_EXTENT_SHARED
- reflink + STI:
    worker calls get_user_pages_remote(..., gup_flags=3D0x1) -> 1
    btrfs_page_mkwrite() invoked, KPF_DIRTY=3D1, mtime/ctime updated,
    after fsync page 0 moves to a new physical extent (no longer SHARED)

- protread + CLI:
    synchronous read-only fault
- protread + STI:
    worker calls get_user_pages_remote(..., gup_flags=3D0x1) -> -14 (-EFAUL=
T),
    no I/O in worker, falls back to blocking read in
kvm_arch_async_page_ready()


Suggested Fix
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
Propagate the read/write intent into struct kvm_async_pf (bool write) via
kvm_setup_async_pf():
- On x86: pass fault->write from kvm_arch_setup_async_pf() in
  arch/x86/kvm/mmu/mmu.c.
- On s390 (the only other architecture selecting CONFIG_KVM_ASYNC_PF): pass
  f->write_attempt from kvm_s390_faultin_gfn() in arch/s390/kvm/gmap/faulti=
n.c
  (and update the arm-on-s390 stub signature).
- In virt/kvm/async_pf.c:async_pf_execute(), pass
  `apf->write ? FOLL_WRITE : 0` to get_user_pages_remote().

Note: a similar change was proposed in Vivek Goyal's 2020 RFC patch 3/3
(https://lore.kernel.org/kvm/20200616214847.24482-4-vgoyal@redhat.com/),
which received no replies and was dropped when the series was reworked.

Disclosure / Verification Scope
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D
We originally observed this issue during real Firecracker + btrfs reflink
virtio-pmem experiments (a read-only guest unexpectedly unsharing a btrfs
extent on cold read). The standalone reproducer, upstream code/git lookup,
trace verification, and nested A/B testing of a prototype fix were carried
out with AI assistance. Because I am not familiar with KVM/s390 internals
and have not manually audited all of the generated code or kernel paths in
detail, I am filing this bug report first rather than submitting patches
directly to the mailing list.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
