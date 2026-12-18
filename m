Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583577;
	b=gnSiGAkKYG+NpZ0/UzUSnvmDKTWgHpGPXnBHEK2Lo+VNRLxz0zaWlAVCdA1s49rOHFvt
	 /5zUcwfB5F9liF5aacwYHwAQ7sVub8tivMve9ixkH22GYGRxAam+8HGJEWPvv7iQWO5ux
	 iN1U16kuM65bM9l14F5dt+Fdn1YZkx1+PXipFxSxWIGFzK7d8F6FgAZoSJuhGhioPCOgq
	 eCZ1OEAY51dnBfJY2NVnik/cPtMx9UKrC02jFFxfQ62D6fhvPn2YwL9+wSOwu8F9a7Fnh
	 rv7/+btxk0Ei3Um45a+cWeUHioWNDDVTjnMt13Csm6wM/ZUZ1UgKrcj3D5GCi1r/aRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583577;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dq4uKkyPn6UKQICIBQLNvEnlWh9UfjdHG/dYMXMVAAA=;
	b=f06KvOZboaI7jzQDoVgbVPiQ6uUlU8kkBzdCZPapRewn0pWI3EgXa26hdbScnNCLTPIe
	 8sm/oHn//nMSTxfVZtRu6RShXjuaKOuf/jpKALZAQ9uzKI5T0zeAUYddvCEmADwdPopeC
	 4DvU0/9AU18ofnYHzYUxmVoITzjgjouqJm46Cpt80C3fGIiQeQeM4T7v9afuX6S2GCRje
	 eG61gN5vFHf64Pe2ze3B8pEJ4x6rjpQDvUuIhgD+sLccNSD9vumBcenrhLYm5d/4bRr05
	 /Nv68pvdXBvmWf1Ll1L75MflQT8oU2rhUuU6LLWMwS3LOJc+Vy4TXcmwxPb5HQSrcFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="biY/dUlf";
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A740606A333;
	Fri, 18 Dec 2026 08:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A740606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=biY/dUlf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797583576; x=1829119576;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Dq4uKkyPn6UKQICIBQLNvEnlWh9UfjdHG/dYMXMVAAA=;
  b=biY/dUlfwnvrwRHXcOwkEp2hCcMYSH4cIEu0BnsBp0Q3Jxyu6u/LFarv
   3jJicOO+UJPru9fUN05caUSASRRZniW//kR1K/hAuGhadZmbAKaVDKpLQ
   r6tJi0c8aBrmpmagbIhfmuC6pC1a15oxSGxPRab/dYm1PK+o+9FNfKuZc
   1pQe6cQTOy9VRpHSditNfl7HoOUevntsmYWNEvdQ9zQfl5QfyxySH+xbO
   AdiRfPdpNF1rVN/SLF75Cpv+KZ17yyDEXhRNeN5fVMftCiNUMXQe8x6L7
   Y57B/zPSoeC+bylAESr+vD/b52Rmda+qKYU2yv83frHj0cbDkoQhAXKwK
   A==;
X-CSE-ConnectionGUID: bv94OHLQTHCOkWsvBt53yQ==
X-CSE-MsgGUID: NRfCKi/3TYOGOPRi4tY7+g==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6654445"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6654445"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:46:15 -0800
X-CSE-ConnectionGUID: RN45x2rmTjOFDro6ckt6Pg==
X-CSE-MsgGUID: ha4KGB4UQdy5971xXQh7bQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18103363"
Received: from 984fee019967.jf.intel.com ([10.23.153.244])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 00:46:15 -0800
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
Subject: [PATCH v5 01/11] x86/virt/tdx: Add a helper to read a table of metadata fields
Date: Fri, 18 Dec 2026 00:43:05 -0800
Message-ID: <20261218084334.21974-2-chao.gao@intel.com>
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

The metadata field readers get_tdx_sys_info_<class>() in
tdx_global_metadata.c were generated by an out-of-tree script. That has
not worked out: the JSON file they were generated from is neither stable
nor authoritative enough [1]. The goal now is to maintain the readers by
hand and to establish one standard way of adding a metadata field.

Take get_tdx_sys_info_version() as an example:

      if (!ret && !(ret = read_sys_metadata_field(0x0800000100000003, &val)))
              sysinfo_version->minor_version = val;
      if (!ret && !(ret = read_sys_metadata_field(0x0800000100000004, &val)))
              sysinfo_version->major_version = val;
      if (!ret && !(ret = read_sys_metadata_field(0x0800000100000005, &val)))
              sysinfo_version->update_version = val;

The read-check-store sequence repeats once per field, and an error does
not return. Instead, each read first checks ret for an earlier failure.

Both can be avoided because each reader fills the members of a single
structure. A field can thus be described by its ID plus the offset and
size of the member that receives its value, and one loop can read a
whole table of such entries, returning on the first error.

Prepare to convert the metadata readers to the table-driven approach.
Add 'struct field_mapping' for the table entries, FIELD_MAP() to build
one, and a helper to walk a table. Annotate the helper __maybe_unused
as there is no caller right now.

Signed-off-by: Chao Gao <chao.gao@intel.com>
Reviewed-by: Nikolay Borisov <nik.borisov@suse.com>
Reviewed-by: Rick Edgecombe <rick.p.edgecombe@intel.com>
Reviewed-by: Binbin Wu <binbin.wu@linux.intel.com>
Reviewed-by: Xu Yilun <yilun.xu@linux.intel.com>
Link: https://lore.kernel.org/kvm/1e7bcbad-eb26-44b7-97ca-88ab53467212@intel.com/ # [1]
---
v5:
 - Rename _type to _class in FIELD_MAP() [Binbin]
 - Collect Reviewed-by tags [Binbin, Yilun]
 - Rework the changelog
---
 arch/x86/virt/vmx/tdx/tdx.c | 42 +++++++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/arch/x86/virt/vmx/tdx/tdx.c b/arch/x86/virt/vmx/tdx/tdx.c
index 96ced0494b68..fff3ba578fa7 100644
--- a/arch/x86/virt/vmx/tdx/tdx.c
+++ b/arch/x86/virt/vmx/tdx/tdx.c
@@ -395,6 +395,48 @@ static int read_sys_metadata_field(u64 field_id, u64 *data)
 	return 0;
 }
 
+/*
+ * Map a TDX global metadata field to a structure member.
+ * @field_id: The TDX global metadata field ID.
+ * @size: The size of the structure member.
+ * @offset: The member's offset within its containing structure.
+ */
+struct field_mapping {
+	u64 field_id;
+	size_t size;
+	size_t offset;
+};
+
+/* Read each field in @mappings[] into the structure at @data. */
+static int __maybe_unused __read_sys_metadata_table(const struct field_mapping *mappings,
+						    int num_mappings, void *data)
+{
+	int i, ret;
+	u64 val;
+
+	for (i = 0; i < num_mappings; i++) {
+		ret = read_sys_metadata_field(mappings[i].field_id, &val);
+		if (ret)
+			return ret;
+		memcpy((char *)data + mappings[i].offset, &val, mappings[i].size);
+	}
+
+	return 0;
+}
+
+#define read_sys_metadata_table(_mappings, _data)	\
+	__read_sys_metadata_table(_mappings, ARRAY_SIZE(_mappings), _data)
+
+#define __FIELD_MAP(_field, _type, _member)			\
+{								\
+	.field_id	= _field,				\
+	.offset		= offsetof(_type, _member),		\
+	.size		= sizeof_field(_type, _member),		\
+}
+
+#define FIELD_MAP(_field, _class, _member)	\
+	__FIELD_MAP(_field, struct tdx_sys_info_##_class, _member)
+
 #include "tdx_global_metadata.c"
 
 static __init int check_features(struct tdx_sys_info *sysinfo)
-- 
2.52.0

