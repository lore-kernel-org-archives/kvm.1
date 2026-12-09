Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777950;
	b=AzGmsNMbw5JBRjX+Y9vxVTrSLyczuTJ1PzDxIWVI68Hcnp1yDn2F/T1VaCVzvxwc7DDe
	 /XQd2B4PL/OBzMbTuX0Z+1LuELOXClAgEfegua8/EOKd9pi1W5bbma2FlthJEdiXz/XaO
	 0IM3kZHB+UM0N/eLA0S+WqRQp/NZEyNAuv8gVIBln/0w/0U+eRHcPrcRkf2I9VC/8CPZN
	 63MHEJSY4ibzYjQDN9NmHFclueilrMmNrp+DaNn76O/N7ca7m1iAHBf8T6NDMz+PW/8ox
	 uvQQFESZB4w18PvUl0HCnSTp86uNDlquvdYuUmtIc9ou3uALFXGVuNH9spIjZHesSxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777950;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZWA9L6lcN6mENj5pY2dHlBkpLoFSDMW3bQK9AKWwQDI=;
	b=p3YHKM+RmOr6bKdODjx0sIg+HyFXxLgsQUc5VzSrKLKgfoIqBKx4EdWbJo4ygsYyzhSV
	 n3MiWSCp7AsIj2GiGebkFlc6NsxO9hb5pJx+w6LrdGM5K/JfatKrDyAKo1VAppxA+4Z0v
	 5qsW+q7yE4JEXoIYGY/T/9fxHh5ccPZkgg2U0Z5oGLZca6gst/JHIrFL4L9nUTGdksdxE
	 Iz9jPy46fya8nhgfgQFkvO3mIAuV52tlNRX7Kes9XTHJpxV63rup4mvm4an5y/Qf/UP+E
	 EjHO4EKTFSR03BDGCs7E6iII8p0rhcsOR2xVSCWkto4tCa+NDFUzYQgl4/w4YzBCAbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OtmSiym4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31568606A339;
	Wed,  9 Dec 2026 00:59:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OtmSiym4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BC831F0092B;
	Wed,  9 Dec 2026 00:59:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777949;
	bh=ZWA9L6lcN6mENj5pY2dHlBkpLoFSDMW3bQK9AKWwQDI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OtmSiym4nA0j1GFtQtQh3T5q7grKcMMwnb3ZB40j2q8t/jYXvegV7Z06j0RsYSfsW
	 +p/3lW8YmFTEk2mOVMNHDrlmuNX6QKOVLPCIq7GfdfNhhK7+dIHanMXiXAb0axyjjG
	 e8VsVxoesQ7BW85YwEK+MIh2JWVLW0G738VDu3ihU8r43RbjVgURIv7e6/0wYxuYyR
	 k+B18oWhVi8tybwKGU2CC7uy6Qo93Gy2blvAP8bEs7AxCvswe8fB62qdEKR4ZuZoht
	 0hVdeEGRMc4e5MiObXGdYUu1LOlX+Jt38+VvYPxDGQ4kbxX6KwYpTEcwqPdTUBeCqr
	 wCM9Cx9B31w6A==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Maxim Levitsky <mlevitsk@redhat.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH v4 02/27] KVM: SVM: Document number of ASIDs CPUID setting
Date: Wed,  9 Dec 2026 00:58:37 +0000
Message-ID: <20261209005902.2515312-3-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261209005902.2515312-1-yosry@kernel.org>
References: <20261209005902.2515312-1-yosry@kernel.org>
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

KVM arbitrarily advertises 8 ASIDs in KVM_GET_SUPPORTED_CPUID for
historical reasons. Advertising a small number of ASIDs to L1 is
currently harmless, as KVM (L0) uses the same ASID for both L1 and L2,
and flushes that ASID on nested transitions.

However, following changes will add proper ASID emulation and a separate
ASID for L2, minimizing the TLB flushes on nested transitions. At that
point, a full TLB flush from a KVM guest (L1) would flush both L1 and L2
ASIDs, so should be avoided as much as possible by advertising more
ASIDs to L1.

Increasing the value advertised by KVM is tricky, because a VMM copying
the number of ASIDs from KVM_GET_SUPPORTED_CPUID may perceive a new VM
with a higher number of ASIDs as incompatible with older KVM (which is
not true).

Avoid changing the value advertised by KVM, but document that it is
essentially meaningless and does not represent a limit or a hint. Also,
more-or-less encourage userspace to advertise a higher value to avoid
potential unnecessary TLB flushes from an L1 hypervisor.

Suggested-by: Jim Mattson <jmattson@google.com>
Reviewed-by: Jim Mattson <jmattson@google.com>
Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 Documentation/virt/kvm/api.rst | 20 ++++++++++++++++++++
 arch/x86/kvm/cpuid.c           |  4 ++--
 2 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/api.rst
index 03d5e1241196a..ad59f3756e482 100644
--- a/Documentation/virt/kvm/api.rst
+++ b/Documentation/virt/kvm/api.rst
@@ -9823,6 +9823,26 @@ the APIC ID is found in EDX for all subleaves of 0x0b and 0x1f, and in EAX
 for 0x8000001e; the latter also encodes the core id and node id in bits
 7:0 of EBX and ECX respectively.
 
+Number of ASIDs (nested SVM)
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+CPUID[0x8000000A]:EBX reports the number of ASIDs supported by the processor
+on AMD CPUs. KVM's ``KVM_GET_SUPPORTED_CPUID`` hardcodes this value to 8 for
+historical reasons. This value is arbitrary and does not represent a limit
+on the supported number of ASIDs, or even a reasonable default value.
+
+KVM allows userspace to set any value (up to 0xFFFFFFFF), and emulates those
+ASIDs by multiplexing them onto hardware ASIDs. AMD CPUs have only ever
+supported 3 values: 0x40, 0x8000, and 0x1000 -- with modern CPUs advertising
+0x8000.
+
+Advertising a small number of ASIDs could lead an L1 hypervisor to perform
+unnecessary TLB flushes (e.g. older KVM would flush the entire TLB when running
+out of ASIDs). Userspace should probably set the number of ASIDs to a
+reasonably high power of 2 value to remain consistent with hardware and avoid
+any misbehavior by L1 hypervisors, ideally one of the values advertised by
+actual hardware.
+
 Obsolete ioctls and capabilities
 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
 
diff --git a/arch/x86/kvm/cpuid.c b/arch/x86/kvm/cpuid.c
index 5c03a49cdaad4..e1e85635b9d12 100644
--- a/arch/x86/kvm/cpuid.c
+++ b/arch/x86/kvm/cpuid.c
@@ -1848,8 +1848,8 @@ static inline int __do_cpuid_func(struct kvm_cpuid_array *array, u32 function)
 			break;
 		}
 		entry->eax = 1; /* SVM revision 1 */
-		entry->ebx = 8; /* Lets support 8 ASIDs in case we add proper
-				   ASID emulation to nested SVM */
+		entry->ebx = 8; /* Arbitrary value for historical reasons. KVM
+				   practically allows and ignores all values. */
 		entry->ecx = 0; /* Reserved */
 		cpuid_entry_override(entry, CPUID_8000_000A_EDX);
 		break;
-- 
2.56.1.987.g2ec0ab4260-goog

