Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583582;
	b=fJk/ocWCSEI6njHh2+PBki/y8bJEt4K9wG2tfZQxJWqPI/qidme/rKnDIPXlXLSyMCYv
	 SkYWoj0pt9j3UbCvkxMTikCOSiKRvrFsVlwM8aaTkrAE/RKQHXyRDcQxxcR7/j89D9wGN
	 IoP7HczvI007A10G4AwXPwDuzTaB5AfSsaji8wn+wU8gjiP0qxMAx1XmQqms1YpWGT/jH
	 wBhdDdwcyRnvV9uG5I4sYutFB5tnljiazXEONMCsFxTL9J1bpDgoAEbZtmYew49xQVOJz
	 drt4vGke5AEoulpJ3stwW9uigieslaUilx1GJqeMgVuocg+VJ6EzRbxvjf84QLcl1bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583582;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w0m5BFkO4ayOz1mqjEogooqF6UcIgT8IDi3c0a/WyfI=;
	b=0pRC3Fhiiigv0J0KcYeoRd1IOzNdsrMjEjrOws+xPBy96oA5LLbXx9rvvt+INhmv/E5O
	 9VnXuINC4k2o9wMR0xZ3/q064c/CKEEphytX6sFnCBe8naUDP3ISpWwUWsv3STj9YbiWk
	 TsaA51VynLVqV6qK2dXShvWLCY+8athrAZb1On/2G1/9k7FRh8IescgUk+VrW7v+7EYWl
	 B0438c2l5IdwnVzZVq1c1z5SpZDj+zGUFAI4laIzvIxo2u5Zl+adew2f8zpQQeHNW8kW2
	 qEdGRrKPG8rnPeh9KGVpLzsP033UP3MXPJPZNGqQrSO2TXOOVK8I31Jfg6DJ0+8qHZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AAIIcXN3;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5301060A3817;
	Fri, 18 Dec 2026 08:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5301060A3817
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AAIIcXN3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797583582; x=1829119582;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=w0m5BFkO4ayOz1mqjEogooqF6UcIgT8IDi3c0a/WyfI=;
  b=AAIIcXN3dkykWZCEAD4EcfTc0/7Q8rMeK9ttfz/4f6uqEcNrxPG0SzGX
   Bfpz4RJ1VE9kLwfjyGV/KTeVxzH6086m2n95KsdBwMT3gzBtAkvxEsKIv
   L/P7cy/0ikkdT+kLSlaA6v6rgHiaAzpv5SOouZeKsBBG+Q1arJeU2Wf+W
   0KWU55lbaCFhIqTd2/oh7O0ff+PyC1qwmwIYPTy42SWHAqcT3syNl8D4O
   vdyMV7eeCIjVF1kM70ufOOFL041tKalqATEXlC3mpg+AXjhnpbaI4fuRd
   sYYMbFbbmAn5n9/+lfy7iUiX0fL2sryC0oxc5fKA4e02FJk1TL0inXNNW
   w==;
X-CSE-ConnectionGUID: vYa26l4yS8iHE6ckCkWBeQ==
X-CSE-MsgGUID: K/nDjn1DS6ilJWTroJCMrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6654526"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6654526"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:46:22 -0800
X-CSE-ConnectionGUID: gbGbaRc6S5igvr/jKfBpDQ==
X-CSE-MsgGUID: fzKTZo8tTQiGTVHvGHWrOw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18103403"
Received: from 984fee019967.jf.intel.com ([10.23.153.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:46:22 -0800
From: Chao Gao <chao.gao@intel.com>
To: linux-kernel@vger.kernel.org,
	linux-coco@lists.linux.dev,
	kvm@vger.kernel.org
Cc: yilun.xu@linux.intel.com,
	chao.gao@intel.com,
	binbin.wu@linux.intel.com,
	tony.lindgren@linux.intel.com,
	rick.p.edgecombe@intel.com,
	nik.borisov@suse.com,
	kas@kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>
Subject: [PATCH v5 11/11] x86/virt/tdx: Verify structure member sizes against metadata field IDs
Date: Fri, 18 Dec 2026 00:43:15 -0800
Message-ID: <20261218084334.21974-12-chao.gao@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261218084334.21974-1-chao.gao@intel.com>
References: <20261218084334.21974-1-chao.gao@intel.com>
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

Bits 33:32 of a metadata field ID encode the size of the field.
TDH.SYS.RD returns every field as a u64, and the table-driven reader
copies as many bytes into the structure member as the member is wide.

The size encoded in the field ID is never checked against the member
size, so a mismatch goes unnoticed. For example, a u32 member for a
64-bit field silently stores only the low 4 bytes.

Add a build-time check which compares the encoded size against the
member size. BUILD_BUG_ON() cannot be used in a structure initializer,
so add the zero result of BUILD_BUG_ON_ZERO() to the .size initializer
in FIELD_MAP().

The CPUID arrays are not read via FIELD_MAP(), so open-code the check
for them.

Signed-off-by: Chao Gao <chao.gao@intel.com>
Reviewed-by: Binbin Wu <binbin.wu@linux.intel.com>
Reviewed-by: Xu Yilun <yilun.xu@linux.intel.com>
---
v5:
- Check the CPUID array field IDs too, as they are not read via
FIELD_MAP() [Binbin]
- Collect Reviewed-by tags [Binbin, Yilun]

An alternative would be to leave the size bits out of the field ID
definitions and construct the IDs from the member sizes, which makes a
mismatch impossible. But the TDX module ABI definitions list the full field
IDs, and definitions with the size bits stripped would match nothing in the
docs, making them harder to verify. Keep the IDs exactly as documented and
check the size they encode against the C type instead.
---
 arch/x86/virt/vmx/tdx/tdx.c | 19 ++++++++++++++++++-
 arch/x86/virt/vmx/tdx/tdx.h | 13 +++++++++++++
 2 files changed, 31 insertions(+), 1 deletion(-)

diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
index 587e1e0ba49a..3a001d89ebcd 100644
--- a/arch/x86/virt/vmx/tdx/tdx.c
+++ b/arch/x86/virt/vmx/tdx/tdx.c
@@ -427,11 +427,21 @@ static int __read_sys_metadata_table(const struct field_mapping *mappings,
 #define read_sys_metadata_table(_mappings, _data)	\
 	__read_sys_metadata_table(_mappings, ARRAY_SIZE(_mappings), _data)
 
+/*
+ * The size encoded in the field ID and the size of the structure
+ * member must agree.
+ */
+#define TDX_FIELD_SIZE_CHECK(_field, _type, _member)		\
+	BUILD_BUG_ON_ZERO(((_field) & TDX_FIELD_SIZE_MASK) !=	\
+		TDX_FIELD_SIZE_CODE(sizeof_field(_type, _member)))
+
 #define __FIELD_MAP(_field, _type, _member)			\
 {								\
 	.field_id	= _field,				\
 	.offset		= offsetof(_type, _member),		\
-	.size		= sizeof_field(_type, _member),		\
+	.size		= sizeof_field(_type, _member) +	\
+			  TDX_FIELD_SIZE_CHECK(			\
+				_field, _type, _member),	\
 }
 
 #define FIELD_MAP(_field, _class, _member)	\
@@ -490,6 +500,13 @@ static __init int get_tdx_sys_info_td_conf(struct tdx_sys_info_td_conf *td_conf)
 	if (ret)
 		return ret;
 
+	(void)TDX_FIELD_SIZE_CHECK(TDX_FIELD_CPUID_CONFIG_LEAVES,
+				   struct tdx_sys_info_td_conf,
+				   cpuid_config_leaves[0]);
+	(void)TDX_FIELD_SIZE_CHECK(TDX_FIELD_CPUID_CONFIG_VALUES,
+				   struct tdx_sys_info_td_conf,
+				   cpuid_config_values[0][0]);
+
 	if (td_conf->num_cpuid_config > ARRAY_SIZE(td_conf->cpuid_config_leaves))
 		return -EINVAL;
 	for (i = 0; i < td_conf->num_cpuid_config; i++) {
diff --git a/arch/x86/virt/vmx/tdx/tdx.h b/arch/x86/virt/vmx/tdx/tdx.h
index e41fc5e4925e..54ba8f1527a0 100644
--- a/arch/x86/virt/vmx/tdx/tdx.h
+++ b/arch/x86/virt/vmx/tdx/tdx.h
@@ -91,6 +91,19 @@
 /* Class "TDX Module Handoff" */
 #define TDX_FIELD_MODULE_HV			0x8900000100000000ULL
 
+/*
+ * Bits 33:32 of a field ID hold the field size code. See
+ * "Metadata Field Identifier" in the Intel TDX Module ABI Specification.
+ */
+#define TDX_FIELD_SIZE_MASK		GENMASK_ULL(33, 32)
+
+#define TDX_FIELD_SIZE_CODE(_size)		\
+	((_size) == 1 ? 0 :			\
+	 (_size) == 2 ? BIT_ULL(32) :		\
+	 (_size) == 4 ? BIT_ULL(33) :		\
+	 (_size) == 8 ? TDX_FIELD_SIZE_MASK :	\
+	 ~0ULL)
+
 /* TDX page types */
 #define	PT_NDA		0x0
 #define	PT_RSVD		0x1
-- 
2.52.0

