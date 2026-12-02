Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796241710;
	b=v3Qcx0XgRbJ8q6rwMbURq4Y70+1XOy3VtKJ+39FAoRaJB8O2Bcf5tU41lJzaAaTE/9td
	 oeciOgmaJ5oPIMmDna93bnw/s7nUJAEai6t75Us+SOV2dbFhExU+94zW3j2G7xU6DHfgr
	 HJE1aKLeAIAl9yKZKSvstrx35rk+vuXOcCIzkgZYvSadVrA+B0MMW39jjgG7DCIJfi+4M
	 yMPyfDsawHZuZJdAl8HI7V5WAu8Lgr21/YT3alQljqXv4KxUrNt5xsWu402dBwWegLcq+
	 dx+99pWgIsQm7jne9dANMuW/mRqIoQxaigOLDAX1sE+KZ18c7Vg9abPGfWgsIYUn0qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241710;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=aue8FJUnvmEPUHIkRRPK+xBZ6uTMGX38CFgfS3ih+n8=;
	b=nOgO+tXRH41mbNWS0VjqzjvqGNTnvVbsZ7O/uZrXuP6254dU9yEl4CfjN5lH6OnRD1sT
	 ukVtMz1LN0DypPSlzTK/2aq8p1JHvj8ghP3p3wT5OdQr6SesNrcWLt/My47eg4eocdGgv
	 5r+1Kfx9dx0vfgJge7NIJ0NqL3xUoKx3G6u48bn6B82SrfoCCzbGZPqC9Jd+h5W/7m3MG
	 gipYDlbOsVcjKQQWhlEfZ+iXSwK3tI0P8XfvEZCV/ngYx+fHCAqVPRnbCGh08JJZtEYSe
	 bmStJSuhLNzO2mo3+7pggppvAAGont4TQfTGB634abgEoxsDTlAqa+AoBYQ6j80QHXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="fo/6Xi/Q";
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F1E606A32C;
	Wed,  2 Dec 2026 20:01:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94F1E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fo/6Xi/Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796241709; x=1827777709;
  h=from:subject:date:message-id:mime-version:
   content-transfer-encoding:to:cc;
  bh=aue8FJUnvmEPUHIkRRPK+xBZ6uTMGX38CFgfS3ih+n8=;
  b=fo/6Xi/QOosY6t3YX0D3EVgP83x4LXxomseMhkGjiOUNBoyO+U61Jlsw
   i1QTMguNWGa7ZL/CFjzZio6DCebNH7CXUBp83TOFsJiU/a+PDY7WqlHD/
   Uvb41vQcrysfv4if5rsIVT2oeRZ/GYUeYbUfAcaS0WNAx1Fvj2aqrjRfi
   XRBWG1ftihShRlvNzE4XItIKyqoXLLRQSlxFGDtyK+MZ0I6mW5yF3dQPg
   2S9K8eOWXRRjxNLepmwppawRiu0qq55CjJb07/tDAY/YVOqzU9MRuq8b7
   8F2I+fqz5rhQErQVHKmm6JmVTMBM0oEk2XFrRr3aQPEHW137vx/05Qsec
   A==;
X-CSE-ConnectionGUID: GNdelFCVTlevS4D83BgjiQ==
X-CSE-MsgGUID: 976NTtMxTRK2vfd0fBym3Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5183855"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5183855"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:59:48 -0800
X-CSE-ConnectionGUID: iaxApPrFTOm8tFr16bMRxw==
X-CSE-MsgGUID: eJReM5wqTy6S5BXbkhUA9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13912264"
Received: from vverma7-desk1.amr.corp.intel.com (HELO [192.168.1.200]) ([10.125.108.47])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 11:59:48 -0800
From: Vishal Verma <vishal.l.verma@intel.com>
Subject: [PATCH v6 0/2] x86/tdx: Use TDVMCALLs directly for earlyprintk
Date: Wed, 02 Dec 2026 12:59:34 -0700
Message-Id: <20261202-b4-tdx_earlyprintk_tdcalls-v6-0-779b5ae3a85d@intel.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33QwU7DMAwG4FeZcibITpOwcuI9EJqSOGGBrp2SU
 G2a+u6kA0HVQ4+/bH2/5RvLPkWf2fPuxpIfY45DX4N+2DF3NP2755FqZgKEhhYabiUvdDl4k7r
 rOcW+fB4KOdN1mUsgtALN3hrBKnBOPsTLHX99+8n5y354V2Zx3jjGXIZ0vbePOO/9FiFsFY3Ig
 UsrLNrQAqB9qWPfPbrhxOaiUSwogZuUqJQhDOSbIFSgNdUsKbFJNZXS3hqj2pYCwpqSfxQCqE1
 KVqoJT05pIqX3Zk2pfwph+ypVKVt/5FpFUoawpKZp+gaQcGWaAgIAAA==
X-Change-ID: 20260903-b4-tdx_earlyprintk_tdcalls-40d1b21a8ba2
To: x86@kernel.org, Dave Hansen <dave.hansen@linux.intel.com>, 
 Kiryl Shutsemau <kas@kernel.org>, 
 Rick Edgecombe <rick.p.edgecombe@intel.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-coco@lists.linux.dev, 
 kvm@vger.kernel.org, linux-doc@vger.kernel.org, 
 Vishal Verma <vishal.l.verma@intel.com>, 
 Nikolay Borisov <nik.borisov@suse.com>
X-Mailer: b4 0.17-dev-e5168
X-Developer-Signature: v=1; a=openpgp-sha256; l=3737;
 i=vishal.l.verma@intel.com; h=from:subject:message-id;
 bh=xIFr2BOQG2yuR6kYqj2CGnds8CzRoBK126GknpOX5OI=;
 b=owGbwMvMwCXGf25diOft7jLG02pJDNkCFWvavWK9eXa9WdH11+DTX43llmVp2xtzZRMPmdz5X
 rOn5+/CjlIWBjEuBlkxRZa/ez4yHpPbns8TmOAIM4eVCWQIAxenAEzkUQEjwwUT9c5NW/g+79ud
 01tW+dH11+K+8CdNgr4xq/8zm3yw7GRk+Kr1PSDtlrCLobjfiq/uK0pzOcM+Out/tT+b/dh0Uut
 XXgA=
X-Developer-Key: i=vishal.l.verma@intel.com; a=openpgp;
 fpr=F8682BE134C67A12332A2ED07AFA61BEA3B84DFF

Dave,

I assume this will go through you - it has review tags and should
be ready for you unless of course you have any comments.

Background
==========

TDX guests have early_printk support, but it is through a roundabout way
using a #VE exception as a functional mechanism. The exception handler
has to use TDG.VP.VEINFO.GET to find out what faulted, and then issue
the TDVMCALL. Simplify this by using a TDVMCALL from the guest which can
directly perform the port I/O.

Patch details
=============

Patch 1 is a cleanup that moves the port I/O direction constants to
arch/x86/include/asm/shared/tdx.h.

Patch 2: Add a new earlyprintk=tdx option, which calls the new
tdx_serial_in() / tdx_serial_out() helpers to perform the port I/O
directly using TDVMCALLs.

The serial earlyprintk path is left as is - TD guests using this will
still take a #VE exception, and the exception handler will perform the
I/O.

Testing
=======

Added a counter for the number of COM1 port I/O #VEs handled:

  no earlyprintk     -  ~63000
  earlyprintk=ttyS0  -  ~61000
  earlyprintk=tdx    -  ~35000

The new tdx option nearly halves the number of #VEs handled.

Additionally, ran the usual suite of CI testing, which covers KVM self
tests, KVM unit tests, and Avocado KVM tests without any regressions.

LLM Use
=======

LLMs were used under supervision to generate some of the changes, to
help understand the scope and mechanisms, create testing instrumentation
(throwaway) to count #VEs in the serial vs tdx earlyprintk setups, and
to drive lab machines to do this testing.

Signed-off-by: Vishal Verma <vishal.l.verma@intel.com>
---
Changes in v6:
- Mostly a resend - rebase to v7.4-rc5, and verify it applies to tip/master
- Link to v5: https://patch.msgid.link/20261102-b4-tdx_earlyprintk_tdcalls-v5-0-b01bc95d44ff@intel.com

Changes in v5:
- Collect review tags (Rick, Kiryl, Nikolay)
- Move LLM attestation notes from the commit message to cover letter
- Rebase to v7.4-rc1
- Link to v4: https://patch.msgid.link/20261005-b4-tdx_earlyprintk_tdcalls-v4-0-3f7c56dd568a@intel.com

Changes in v4:
- Rename the tdx_inb()/tdx_outb() helpers directly to the serial
  accessors with __noendbr annotations, and remove the config ifdefs
  from early_printk.c. (Kiryl)
- Rebase to v7.3-rc6
- Link to v3: https://patch.msgid.link/20260922-b4-tdx_earlyprintk_tdcalls-v3-0-6ebaa599df10@intel.com

Changes in v3:
- Drop the ttySN and baudrate option parsing for earlyprintk=tdx (Dave Hansen)
- Link to v2: https://patch.msgid.link/20260921-b4-tdx_earlyprintk_tdcalls-v2-0-ad1fde3f25fd@intel.com

Changes in v2:
- Rebase to v7.3-rc4
- Move the TDX hypercall helpers into coco/tdx/tdx.c (Kiryl)
- Add a new earlyprintk=tdx option that implements the direct TDVMCALL
  path (Dave Hansen)
- Link to v1: https://patch.msgid.link/20260910-b4-tdx_earlyprintk_tdcalls-v1-0-4b2b1bf9001b@intel.com

---
Vishal Verma (2):
      x86/tdx: Move port I/O definitions to a shared header
      x86/early_printk: Add earlyprintk=tdx to drive the UART with TDVMCALLs

 Documentation/admin-guide/kernel-parameters.txt |  8 ++++++
 arch/x86/include/asm/shared/tdx.h               |  6 ++++
 arch/x86/include/asm/tdx.h                      |  4 +++
 arch/x86/boot/compressed/tdx.c                  |  4 +--
 arch/x86/coco/tdx/tdx.c                         | 37 +++++++++++++++++++++----
 arch/x86/kernel/early_printk.c                  | 20 +++++++++++++
 6 files changed, 71 insertions(+), 8 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20260903-b4-tdx_earlyprintk_tdcalls-40d1b21a8ba2

Best regards,
--  
Vishal Verma <vishal.l.verma@intel.com>

