Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063264;
	b=T9AlVvvo7i8cOntZBiNh5xYiJsHrn/IIzXmBf6aMQ13eL9Cqn4axNxfCwB5CkuX89Ndl
	 KtfwP7G/aUsr50VEFj/bKHtuFg41uqhRsLMfvfplKsNBvGvQT75J/Zn7spo3eOk66bEVG
	 0d7mGvGWoGramNZJ2IizjhJEtP/eWjEH0A89avyQ0F2hp2ltcURoSDV2JL19Hhzew64Bj
	 cijFkzxBvHR66AmsZ1QFVpdHMHbaXl+FkC0s+OCueDhXCe117mkToSTcolcJBtVBCZOqd
	 CEMQTdkAVTs2P1+/SJvpmi6Il5JfEzdqvJV+7GkOobseITvAOUUSRci3bkVImB9nkpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+VfacZOLtANIuGRM2vEV687KNXCdRJL8labWPMyoVBs=;
	b=ZcDuBxwlbOILsoh9QDuY/5lkxFOkyudH0C8EgH6+M3gCsuz+uYYmxO0Ulehii96CJyMF
	 RA7/qB+OPmVcIcLmnZpb7UuzRvyFWeifRCkCi9GxshGxiXhK1xHkhyhcskFqG/1ntQn84
	 38tteUoEIBs5wyb8BQbEVIQmz+Vf+p5QS6QsJLqgKlwXt2U+2EKgO31A7UKkHliOkCOOJ
	 XacCxfHa42VJrMdzdqwmINd3qxHOe5RmpiTDgq3xyaDuBZloZgZQ4bvYJJwAzghapPAzV
	 t3BYImCCxjAf/ajRFbHE8k7Xu9WXoEVyoYBLg1ALpYEu3JgivsQR4LRmL8M2XcWikEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tMawFHPe;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE9B606A68D
	for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 22:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FE9B606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tMawFHPe
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-56074c14164so23079141cf.0
        for <kvm@vger.kernel.org>; Wed, 23 Dec 2026 14:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063262; x=1798668062; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+VfacZOLtANIuGRM2vEV687KNXCdRJL8labWPMyoVBs=;
        b=tMawFHPeoe277Fmfa8rgNfYgWENGvtbEbbJuflWDq78qaGb/7zxn65EVAkU9+xA8bp
         2WP69S8vMA7vw/y3WTRgKf+rrBvn4oZzZHD7iRjZ5ybvFUga6SLLNREf+7OytR9bedpU
         ydGQ5hIhTSMFbKb4M93mySiOsG31E9VGLZH8fwGD5blWLnKs9JES2ExAsOfJLmBbOywW
         Jnct1pnKaLyrwBJuc1ryCkkPDPSemxT9njjUN1DQHQemxb/Klt0JIwDoFyZeTLSiUZR4
         Z94CAV0HPaHzWSEiH7SdEi45dVgVrMju1Bi5hSsLFeS0RnwpFPi1IvYGDAFc0TXo1rqs
         f9yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063262; x=1798668062;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+VfacZOLtANIuGRM2vEV687KNXCdRJL8labWPMyoVBs=;
        b=MpYJhsYUH9fLTn7cJ6v5Q4yRdIoILx1DVyO8GWjukHijgTUNBaRbKdeJABhKEZdK6Q
         FHjUrTMsUWWinCNRIQZjw3zH+vizNNMBizhEDgzhkieUt7XAH6vA4nS/uRUHi+nobfkY
         LDRg9j4cfKigjFx/D8H2ZsSRd6IPBjTut42pyw69fvQ/CTHAytxFg5tkK3iSuML/2/3q
         jqV+RDhN0qgwXKKCLpqPKsmlfCf251y5IvIGRt/zqAlwLkAyx44ZMJkA9MjC0aaBYdT8
         Dq2Rvlp8KyIg8S0yezotM5Yr31Qw+cGJal0opVciq6JIvlVQT8mjrRcgfTBR0YAdBRA+
         swpw==
X-Forwarded-Encrypted: i=1; AL+hErEHlS1GJjR6wKIIxNRzeCm98HqCx4R5kzKK7NtXhI3uFF4fJ0CR81LdXkQyehCbzawDvSw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoiVrBJ5sfw1A448nXJalP1v1JDDfzktPzjlERrRe5CrH3IGWO
	IZntY23ZAD3ijEHPLNYhSPcndgkSd297PTwwkwNJWRA/DHakO16qf0bC
X-Gm-Gg: AZFdTZeWiaMHfpUY0jN2bwXGXFQjIJqRYjfVjnDfMk9Rjfms2zMLOw/3bX0OcpfsWnv
	DqSPelXJTod3l7gKVxpDcq3h01N0k08kixHiRSw5t7LcNFCI0gW5k0PmeidjhqpCGPtXnZc4AAF
	uU5hMYgbS5q5laUulfZPtua0SoFjBcHfn3EyqGXfkmtzFxigO9tFPtOzoXOi6aWDuf7rjLXKPMV
	/AHouCi73eZHnzCQKIPxrV8/uKAKCpFoMQxCqU1/N24FsHU99T2OQT4Taj0NBopCew4ezQb4YTH
	nq8gUIJkdXHVh38d/lcZ6waPZBRz4ddIIO+HycH6z3jLM7bzE1r8bzUKRSzFoLAI7+Iw2dObZUR
	v9n6x9+mM7h/07YLz0B5WqnyYQMvxrnf1REj4TWnKtvKa4WnqWw5h1fXMKtBCh9EQ7l2K/p+LvO
	T3xYjTfuglJ35GEIxrPSuyBBA3ACRLkleJFKclxxHT5s/oHpLtwGEy8yQgbC2lNACEK5I9B5Fav
	5hFkopA3HI9U2F8XqQCzJJFVz4Z4Nv7eKFT40gT/L0dEACcskEfQhM4PqdS3waXhc5nF/T5CoyP
	LjOhe+bm32cPE5U3d5sTIkth7dAbs7UTeOANqHgHdGf57hB2WkN0PseG7Zr7HXeF0EtWXgPSN7L
	MuxT+mo/i0RDuuThVECwNKHTXFw==
X-Received: by 2002:a05:622a:1ba7:b0:55e:8a0f:8fbe with SMTP id d75a77b69052e-5608f472fcbmr127256431cf.41.1798063262505;
        Wed, 23 Dec 2026 14:01:02 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63ccb4sm128665921cf.6.2026.12.23.14.01.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:01:01 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: pbonzini@redhat.com,
	seanjc@google.com,
	kvm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	deepakrajko14@gmail.com,
	regressions@lists.linux.dev,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v4 1/4] KVM: VMX: Report event vectoring error on EPT misconfig
Date: Thu, 24 Dec 2026 01:00:53 +0300
Message-ID: <20261223220056.58-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223220056.58-1-ndokutovich@gmail.com>
References: <20261223220056.58-1-ndokutovich@gmail.com>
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

handle_ept_misconfig() treats any non-zero return from
vmx_check_emulate_instruction() as handled and returns 1, causing KVM to
re-enter the guest without clearing the pending event.  This regressed in
commit 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in
check_emulate_instruction()"), which made vmx_check_emulate_instruction()
return X86EMUL_UNHANDLEABLE_VECTORING when emulation is requested while
the CPU is delivering an event and the emulation type includes
EMULTYPE_PF, and removed the EPT misconfig special case from
__vmx_handle_exit().  If an EPT misconfig occurs on an IDT access while
vectoring an exception, KVM re-enters the guest with the event still
pending, immediately takes the same EPT misconfig exit, and loops in
KVM_RUN without returning to userspace.

Handle X86EMUL_UNHANDLEABLE_VECTORING in handle_ept_misconfig(): report
the event vectoring error with kvm_prepare_event_vectoring_exit() using
the fault GPA and return 0.  Keep returning 1 for other non-zero results.

Fixes: 47ef3ef843c0 ("KVM: VMX: Handle event vectoring error in check_emulate_instruction()")
Reported-by: weibeu <deepakrajko14@gmail.com>
Closes: https://lore.kernel.org/regressions/CAMCw+dkFnoSautmGEux9rvUcR7MY+aDLCWN25FfHYBvVmVf6pw@mail.gmail.com/
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 arch/x86/kvm/vmx/vmx.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index af52568b551b..edf3239d2dc7 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -6008,16 +6008,21 @@ static int handle_ept_violation(struct kvm_vcpu *vcpu)
 
 static int handle_ept_misconfig(struct kvm_vcpu *vcpu)
 {
-	gpa_t gpa;
+	gpa_t gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
+	int r;
 
-	if (vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0))
+	r = vmx_check_emulate_instruction(vcpu, EMULTYPE_PF, NULL, 0);
+	if (r == X86EMUL_UNHANDLEABLE_VECTORING) {
+		kvm_prepare_event_vectoring_exit(vcpu, gpa);
+		return 0;
+	} else if (r) {
 		return 1;
+	}
 
 	/*
 	 * A nested guest cannot optimize MMIO vmexits, because we have an
 	 * nGPA here instead of the required GPA.
 	 */
-	gpa = vmcs_read64(GUEST_PHYSICAL_ADDRESS);
 	if (!is_guest_mode(vcpu) &&
 	    !kvm_io_bus_write(vcpu, KVM_FAST_MMIO_BUS, gpa, 0, NULL)) {
 		trace_kvm_fast_mmio(gpa);
-- 
2.43.0

