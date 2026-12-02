Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179175;
	b=lIcIWe+bTNC4CtRMEe1358ps3r9khQOnSwbwzkY9i5wRwnLwoPpfQZ0q1j6+Ajvaddcc
	 9PZVRxEilMYQtIcNHv9maZllcbkLFb7Fv20CO/UO7mt0HfnUq86A72s3zMtk+Qte02Hv5
	 zGtQtYA6SJ10tczY4F+bpDPqFUdliuLsfzwp5cRr6f4XM0srA4OX4z5mHOS3xwOkydHPL
	 wCWwMMdqOE2ZkGIAdTv8B4h/jxZbsZaE4aYyflLb7m3fblb1N7X9neQKbfzGZBPHaZFsW
	 Lv2WEx6XYwO8HDdHdYkBz8aUlWRSSsdk8D8XQw1eRLYXTaqtK09Y+/AM8Crsc7R+mwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=TMeReKoC4NvpZzCgrCHSVmIs0gx+dcl0dloObctf+IA=;
	b=bn1EkzN0cQMVVSNr5oiVL1OScZGf1B8kZjcejI0eV6ZfhtHU+CmXx17J5+o15cuFijkC
	 PpeGQvu3MZHftQupUSNpbwVNXjFEdawimKAe46r4C6DjU+dNd4KE7vGxarfSzPN+HoOlX
	 1JHq8LAYUm5JZEZtb3ZdEwHKaD+AwT1gxPUCG7BBCL6wFc52VJQAWap9cLUXywP35DNpy
	 8CZJMn+8O8DawK3MfDwRxz/VYg/WH+N45bq/Ad+hzQzyT4he3Ong4RjkqtysQxhZNljjJ
	 M3GulIt8TdfE5OfjU6mXTEAnFl0GRmjiG47LxUJaENWXiYoH7ZGvRirBS7sx0f8Y+fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BXv3kqzX;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DAC460A5BFD
	for <kvm@vger.kernel.org>; Wed,  2 Dec 2026 02:39:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DAC460A5BFD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BXv3kqzX
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2efa9aea3c0so167569875ad.1
        for <kvm@vger.kernel.org>; Tue, 01 Dec 2026 18:39:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179174; x=1796783974; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TMeReKoC4NvpZzCgrCHSVmIs0gx+dcl0dloObctf+IA=;
        b=BXv3kqzXilwOwREV1H+dQcA33DtmLdueoqSci1UQLZDbSq6t8GDNCroM5V16NP5db3
         bW0mxxvh0uGlqL4Osj4LBT5MnJxWVfam5P2/wPeU+8xcUpAJVs1OGb8peva/XyytgZ8o
         IR+OonDXhJqyb3ZpvIBiSI+GElhvwLORnmdxNbgBwWb5xGuU83rk2pnJ7EGGmLYLdzuf
         oIXJGX/5B/ry9s92lac80T2SU2rxZtF8LPkTCqIEVXX+6U1D4Hbc4Ys6U1/98dvuNuB+
         RHSpd2oDCkeitYAo1wiEwgkYTIedTz7WERzuyFhBA6lSn86qG2AGPaZut5/IpOVI0GKn
         4Oaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179174; x=1796783974;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TMeReKoC4NvpZzCgrCHSVmIs0gx+dcl0dloObctf+IA=;
        b=VMQhSKwZmR99ZJqKeEFtVttznglVKNKC+fIoI4iTctwJ8nz6zc+vgm4lmVj0IAjXHQ
         gvOXc3D/nVcOSrciXpd0Exob8moETWeTedvGVa6MhIc91VGmS1vD6Iw1tKb5AQ0nKztb
         k+DY7jC4G7kVQWFiKN5xb0N3StzD30B5luGpu89nDY/sizbzQYGz+/c09aSKIpu8qQIh
         duRR9xk1sO6QiT/mmkNwriBSAsFe5EcvevaxLi1Lu3FMI5a/yN4wYokviQf7MACS+Ps6
         rx81ZbSlthmQ/NMvK2pJmtcazvfnNf7654Hf56Rm4zvtspFhSvRCP6PgFpf3Hv8MecJ6
         YKKw==
X-Forwarded-Encrypted: i=1; AL+hErEPFkJPWjCStGYQQ1Y4EB/S8R0PQkLh3SwMfnzMp2zlgl6x+Tej48LCmQXeekF/LPepH9w=@vger.kernel.org
X-Gm-Message-State: APuU4Z+U8PZFz18BKDzXEjXpVl0KsrTUvNEWMEWkKiWcqJw7cQ8PDUH6
	Q3D/BeO5a9BTgbLX4C+HLOHj7joEPXEoU07vTAfizB7g59cmOag3mpZdLiw+QlCYML3EQH6Nnau
	ov80TKIQ4i3SzuzgTd8ogTw==
X-Received: from plrc4.prod.google.com ([2002:a17:902:aa44:b0:2f0:43fa:d088])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:440c:b0:2f1:4efb:5636 with SMTP id d9443c01a7336-2f14efb56c4mr81598785ad.61.1796179172966;
 Tue, 01 Dec 2026 18:39:32 -0800 (PST)
Date: Wed,  2 Dec 2026 02:39:12 +0000
In-Reply-To: <20261202023920.595207-1-jthoughton@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202023920.595207-6-jthoughton@google.com>
Subject: [PATCH v2 05/12] perf/core: Don't unwind the user stack without an mm
From: James Houghton <jthoughton@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	James Houghton <jthoughton@google.com>
Content-Type: text/plain; charset="UTF-8"

get_perf_callchain() only checks is_user_task(current) when the regs it
is given aren't user mode regs. That's fine for perf events: a task's
own events are torn down by perf_event_exit_task() before exit_mm(), and
samples from CPU-wide events go through perf_callchain(), which already
skips the user callchain if current isn't a user task with an mm.

However, BPF's bpf_get_task_stack() (and bpf_get_task_stack_sleepable())
call get_perf_callchain() directly, passing task_pt_regs(current) when
called on the current task. Those are user mode regs for a user task even
after it has gone through exit_mm(), e.g. when the helper is called from
a program attached to exit_files() or to the dying task's final
sched_switch.

perf_callchain_user() then unwinds the user stack without an mm. That
access does not reliably fail: the user half of the address space
belongs to whatever mm happens to be lazily loaded, if any, so the
unwinder may read another task's memory. This affects e.g. arm64,
riscv, loongarch and csky, whose perf_callchain_user() doesn't check
current->mm itself.

Check is_user_task(current) regardless of the regs' mode.

Fixes: fa28dcb82a38 ("bpf: Introduce helper bpf_get_task_stack()")
Signed-off-by: James Houghton <jthoughton@google.com>
---
 kernel/events/callchain.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/kernel/events/callchain.c b/kernel/events/callchain.c
index 9d24b6e0c91f..a451ca2a5573 100644
--- a/kernel/events/callchain.c
+++ b/kernel/events/callchain.c
@@ -245,11 +245,15 @@ get_perf_callchain(struct pt_regs *regs, bool kernel, bool user,
 	}
 
 	if (user && !crosstask) {
-		if (!user_mode(regs)) {
-			if (!is_user_task(current))
-				goto exit_put;
+		/*
+		 * Even if @regs are user mode regs, e.g. task_pt_regs(current)
+		 * passed in by bpf_get_task_stack(), current may already have
+		 * gone through exit_mm().
+		 */
+		if (!is_user_task(current))
+			goto exit_put;
+		if (!user_mode(regs))
 			regs = task_pt_regs(current);
-		}
 
 		if (defer_cookie) {
 			/*
-- 
2.56.1.911.g883d8bcb20-goog

