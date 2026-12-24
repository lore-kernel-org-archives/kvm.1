Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798134657;
	b=EBaWxmTnCQ99AIm5lJt9yNZ3flSbQxfjDb0YZ2lUxHEyJ6SZ1ihb5tuFLP+iZtnb1upu
	 CbwsRe+zD9YVx9gaj9n0DtwU+VccE3XDghRbz3QiixK1dMvAsOBURkxlvu/GJFdInDq1q
	 ADUDsjPJqEdfmYnP22o25QONetNY2rVS+grQSzai3MKfpfqwTIbjGHgLoT5iuIDOmRtxj
	 PzrTIN7gnUS1bnIw0JehVQ5XR7dUFw9aVzr0AcxWrFQXd4mvm01ABMq7PeegjgN7v7A+4
	 csbVCFL+f9EB4uiw9DKFe6bSDbBFh9Z3VN2YKDSTzWumFimPKKDxh2WIjB5t6tziGVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798134657;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bVB6hgG0YlBb26a0wa8slhbIjHg2COea3tkGvKdqm7w=;
	b=fO1phOvMl4gHc1686JRpAB11okFeKJRlrvq/2SuReqB8z+36SdgjdirqSWWxnm0HH0++
	 X/D9Vv1jommw/7mU8lrMBzrQo6kyEQw0p47T/vT7/e8qh/nS9MCvS6rWmU5pAcUTYGQRu
	 bRQXesKcz89dOSC1ChWplse0R/TRKZvOM6FKW2yq/uhndCHLHG8nZSsw6VyMQS0QhZlmg
	 0i9KoAMnx4yJO4Rzljg5hviW8NpDVa4x0F3bG53XKrgWjVLTLyxXcyqveVTc3SqmMmHzI
	 Gv8tibk3Q7yOAiap64GEZbpmEalvM4u8hO681ncnN/I9zB6IlciRuzoB+ms6UdAf5MQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T92PsoDe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A80606A338;
	Thu, 24 Dec 2026 17:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T92PsoDe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798134657;
	b=ezWoPdRLicwiIsDg5V2jY51oB2jxFMy4altWbBd7GupG4MBEqUj1w/FRcyzOX/2l95OY
	 ig6V1q1MBOU7SwVc3hlp2CLbXJs9AwJu8U/8mwRPWXd3+OOmM5wIndkIssHfoKdAEBCXw
	 Sket4UIs74ujP78+RT6J09wucKeSAisFjFYIu/uBajGFrrdD839yscu56jyQVBgmx1+vS
	 oUHaenOKM0rOm/DWctA46/UcFWYdcyGwviLCpHNt0RiaaZp8D1J03+Umi8FNW0gTzgvLg
	 ds1V4StFL2PKM/TiJgvWBmWQA5srllf5gIbvwhcpyzOo563GoaTJl7OU9DPnfGgUhMg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798134657;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bVB6hgG0YlBb26a0wa8slhbIjHg2COea3tkGvKdqm7w=;
	b=CJwBJJP1OPYHTXkJXdHU4NPRwAL0KOzjy/C8JQLXuVPLFoPWv44558GFhuttQXUAi+n6
	 1hdxVBNkiKawTNgjK97Usb1dsCg3XR5DGQ5dPnoYTdRsEuJWP703CU14mjl/PiPaEm5x8
	 xeWOlyVJKf7oC5IryXUX2f44gGe/h1k/QMSO4Xbt+W0jYIyGHf0juysvztrXT3F5mtUZa
	 uI2iHQ0DXfo1YVdHvEWhUX+GilPCv/5XIOckrfQ8zqimK7s+yIig8Z21qUKKmxspvrVbl
	 X2ynwk7v4khvD8yVYYkpYeouGyEI5VjFV/d6Eppgrgg2JgQPu3fg0VLcJcn9EVnLoZg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D23361F000DB;
	Thu, 24 Dec 2026 17:50:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798134657;
	bh=bVB6hgG0YlBb26a0wa8slhbIjHg2COea3tkGvKdqm7w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=T92PsoDe17n5Q0sEOAgX1+QVN7jhLw79tQymsyqR2oIhgDltEtiSvnXA6ILpBKn5p
	 3RObInNqH8FIR8hB3I2OuCHOjXwFG3H98Vml4n8KvRDySiWcE5mQjNzZ2rSj8dqOiD
	 fR2GPQyWxs3TbVhRTXks+tBcWe8UnNnSRKXIwQucPuYbeYiy9XP7GE1WM/e1ZS2Gn4
	 MroTxzaH6PPJQJKPwiZHxeQc4E6g7Y0eWxAG9AZGzziMSzqUuIvPngDIDSZg+FHjwV
	 jnTd2C3S25TG2fRjTYE3jAnHJVZdCIGCCnmtbRJBtFIwGJPhKBLrtyKC19i2INasA6
	 5sYoUmckiWu6g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 62FC757653;
	Thu, 24 Dec 2026 17:50:56 +0000 (UTC)
From: Ahmed Abdelfattah via B4 Relay <devnull+me.ahmedabdelfattah.dev@kernel.org>
Date: Thu, 24 Dec 2026 19:50:54 +0200
Subject: [PATCH 2/3] KVM: selftests: Test restoring nested VMX state in SMM
 without a vmcs12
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
Message-Id: <20261224-kvm-nvmx-smm-vmxon-v1-2-4be7f5c5a435@ahmedabdelfattah.dev>
References: <20261224-kvm-nvmx-smm-vmxon-v1-0-4be7f5c5a435@ahmedabdelfattah.dev>
In-Reply-To: <20261224-kvm-nvmx-smm-vmxon-v1-0-4be7f5c5a435@ahmedabdelfattah.dev>
To: Sean Christopherson <seanjc@google.com>, 
 Paolo Bonzini <pbonzini@redhat.com>
Cc: Vitaly Kuznetsov <vkuznets@redhat.com>, 
 Jim Mattson <jmattson@google.com>, kvm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798134655; l=2676;
 i=me@ahmedabdelfattah.dev; s=20261106; h=from:subject:message-id;
 bh=bKxj5NMqf1SuTOj3swK52dWgpCD5zFVATeWgJrVUMRE=;
 b=QTRE+IEiAP5VF21h1MBuNpMs1t9GxKvuNEBqgw1APqwxNoF3K9B+WFfLEnMwY2/4/hq1OjNL5
 b7bCI2b22lyDBi9du7lGCVFyuT/qKdvTreBx6owGlrdvV4oH7Hpn5Aq
X-Developer-Key: i=me@ahmedabdelfattah.dev; a=ed25519;
 pk=DHEHKU4PddrkJ/iYMZpwyyXsFyIQ6ySjTttKLrt9YqI=
X-Endpoint-Received: by B4 Relay for me@ahmedabdelfattah.dev/20261106 with
 auth_id=1438
X-Original-From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
Reply-To: me@ahmedabdelfattah.dev
Content-Transfer-Encoding: 7bit

From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>

Put the vCPU in SMM, restore a nested VMX state with
KVM_STATE_NESTED_SMM_VMXON but without a vmcs12, and verify that
KVM_GET_NESTED_STATE reports the same SMM flags.  Also verify that
KVM_STATE_NESTED_SMM_GUEST_MODE is rejected in such a state.

Signed-off-by: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
---
 .../selftests/kvm/x86/nested_set_state_test.c      | 44 ++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/tools/testing/selftests/kvm/x86/nested_set_state_test.c b/tools/testing/selftests/kvm/x86/nested_set_state_test.c
index 831380732671..269e6072b7cf 100644
--- a/tools/testing/selftests/kvm/x86/nested_set_state_test.c
+++ b/tools/testing/selftests/kvm/x86/nested_set_state_test.c
@@ -84,6 +84,45 @@ void set_default_vmx_state(struct kvm_nested_state *state, int size)
 	set_revision_id_for_vmcs12(state, VMCS12_REVISION);
 }
 
+/*
+ * Verify that KVM restores VMX operation in SMM, i.e. the SMM flags, when the
+ * state has no vmcs12 because no VMCS is loaded.
+ */
+static void test_vmx_nested_state_smm(struct kvm_vcpu *vcpu,
+				      struct kvm_nested_state *state,
+				      int state_sz)
+{
+	struct kvm_vcpu_events events;
+
+	vcpu_events_get(vcpu, &events);
+	events.flags |= KVM_VCPUEVENT_VALID_SMM;
+	events.smi.smm = 1;
+	vcpu_events_set(vcpu, &events);
+
+	set_default_vmx_state(state, state_sz);
+	state->size = sizeof(*state);
+	state->flags = 0;
+	state->hdr.vmx.vmcs12_pa = -1ull;
+	state->hdr.vmx.smm.flags = KVM_STATE_NESTED_SMM_VMXON;
+	test_nested_state(vcpu, state);
+
+	vcpu_nested_state_get(vcpu, state);
+	TEST_ASSERT_EQ(state->size, sizeof(*state));
+	TEST_ASSERT_EQ(state->flags, 0);
+	TEST_ASSERT_EQ(state->hdr.vmx.vmxon_pa, 0x1000);
+	TEST_ASSERT_EQ(state->hdr.vmx.vmcs12_pa, -1ull);
+	TEST_ASSERT_EQ(state->hdr.vmx.smm.flags, KVM_STATE_NESTED_SMM_VMXON);
+
+	/* SMM guest mode is invalid without a vmcs12. */
+	set_default_vmx_state(state, state_sz);
+	state->size = sizeof(*state);
+	state->flags = 0;
+	state->hdr.vmx.vmcs12_pa = -1ull;
+	state->hdr.vmx.smm.flags = KVM_STATE_NESTED_SMM_VMXON |
+				   KVM_STATE_NESTED_SMM_GUEST_MODE;
+	test_nested_state_expect_einval(vcpu, state);
+}
+
 void test_vmx_nested_state(struct kvm_vcpu *vcpu)
 {
 	/* Add a page for VMCS12. */
@@ -245,6 +284,11 @@ void test_vmx_nested_state(struct kvm_vcpu *vcpu)
 	TEST_ASSERT_EQ(state->hdr.vmx.vmcs12_pa, -1ull);
 	TEST_ASSERT_EQ(state->flags, 0);
 
+	if (kvm_has_cap(KVM_CAP_X86_SMM))
+		test_vmx_nested_state_smm(vcpu, state, state_sz);
+	else
+		pr_info("SMM not supported, skipping SMM nested state tests\n");
+
 	free(state);
 }
 

-- 
2.55.0


