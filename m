Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834317;
	b=SOyf/ajJf85Zsj2XKsJGOeeHit8hs6gs8GtTuHMoJguAk+9n87xr/i70q+qDIXmkFFiR
	 x22G3QGGSeqDgX5o7iDiF8zIr9hcQaAI9DZUm2PoE1slVpZlX7aDc+p3+J4hOxjTYLAPV
	 qYV+ZqxbYfFIgLDi3+qXCGrdSEiOPzTC1cRb8qricdXTJ3bQsocDciyryTkZZln+vLHID
	 8U9Ou8tA3m+1HuOZXIrqJQVj+fzt4zkh+ncQxjvGPMGsbdLEJtTI73+OwQHLw98SuUBoz
	 2lj8RWBm5Hu8ATBDjNWVt7pcgdl3rWOQGY4+acUg7Lsnj7J6ex+a0CZtV54xZwWVvPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=zL80qH7x42L8I11NFwxu+EgdjXiHVv0FPC5zY3YWJl0=;
	b=v2/QXdrocHweTnzxmIW49Rup8UaiYO8h2tXFU5sxuskQodXMFP9zoKnaE4GxlRUdhVDV
	 ex6jCgoxOGA194DQ3CEvI84YHPxRNx9UJ8FZhF3ieNbvJK3KWAq6BIwSJJqRahUkJlyVc
	 Oc7TI73IcXHS50obBh8SvdBNE7zYRaVC0dXEenifZnJafKFGUoHr+7ng2EzQEl+4f0n7b
	 jOisOoFouPUZaCQghfS1lmaFKwBpytKsYr0Vs+YfO4pXTold8WHVjOHmXMoS1QIwT93CJ
	 B8hVdR75L2fl9k7zLQbiZtqR6DunvPhT0b9S37/v1KQMX04jtpLJTHjDi12obtmUxmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f9ptOOEh;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C32160A2606
	for <kvm@vger.kernel.org>; Wed,  9 Dec 2026 16:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C32160A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jthoughton.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f9ptOOEh
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f03aa5ff3bso16022245ad.1
        for <kvm@vger.kernel.org>; Wed, 09 Dec 2026 08:38:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834317; x=1797439117; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zL80qH7x42L8I11NFwxu+EgdjXiHVv0FPC5zY3YWJl0=;
        b=f9ptOOEhSdlxhcPPtAjczj+398v/OtGi73C9wUxvW+AJXOtgQZiQR5VQwVAh0B81Ta
         nUmJXdDkEKbetEJUyFF0qaaWqDT7mN9S/qzCX2Z0LSWsl88RFm8V3faRnRMWAVeFUR+9
         ZqqWUmKvv5tuy3lYZow+dmSnc8Rp+8gHhiFw65RpNyHrxFkhHXi67csUioLi5mtgchST
         gB0pVEjk/6JTej5Uaex0Np9FtsPdkth4Rjmt4TQxpjnb5GAf9u1K7ckd5jpLwXyOZrLQ
         2n96hLoWS0d/sKfg6+QoIupy5ixzemutYdmTTUsb4mIZNAuYZZ9nI0nvIcb9dvuWP2dH
         s5Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834317; x=1797439117;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zL80qH7x42L8I11NFwxu+EgdjXiHVv0FPC5zY3YWJl0=;
        b=Bt7NmJmNcRJ7ow65Gv9fV2x60MQY/Qi8ZfyCtx56EAfOrTWemOeTXiopTDbvmwGRh3
         L0HDyYjGPkxhPJQ3bHlX2SQun1bnRD2273MxTNWiw61OUCB98IIFJsa7S2NaWmATYXRG
         0Mq1RrGiWWny3+ecfzOieJ2NMX8v8sv4Jfuj0PDqyPzBxPxvxK5A6cXNrAdnugmUBUAP
         UaStWygnOXiJupEus0m31zP+svcSPJ31w+50BVZWnC/y/IH48L0o7I+VgZ2kSRaA5CVc
         2tlYUCOx759zLs7EqetwBlC1LRLgDBrSDMJE0mcaRMn0VtWZ9X+hcSQRG8KypP7tjCYp
         8Peg==
X-Forwarded-Encrypted: i=1; AL+hErGm0iXidNLse1dlrYIdMNA3kRXg3eCL1vP6FWPzlB4Zw3AukaOsoSNhIYkWZaeKA9I4Dds=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6avU3x9swZFs8y6q0gdRdwzPi9FOqLHrDgFbv1WL8pKfyvjFy
	8C/7xVU2zqj+xE9Alcg0+TzpjghxaaT53tgn644GezAFp+H+BUQ/CfwugHyF9BNwS+mG3wUSsU7
	S3a3cBbGoLaQDQMfVbXTsiw==
X-Received: from plpp17.prod.google.com ([2002:a17:902:c711:b0:2f0:2f04:d740])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:c12:b0:2f0:d976:651d with SMTP id d9443c01a7336-2f42c42f50amr22729315ad.14.1796834316365;
 Wed, 09 Dec 2026 08:38:36 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:22 +0000
In-Reply-To: <20261209163830.476066-1-jthoughton@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209163830.476066-3-jthoughton@google.com>
Subject: [PATCH v3 2/9] btrfs: Don't copy encoded read data to user memory
 when canceled
From: James Houghton <jthoughton@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Laight <david.laight.linux@gmail.com>, 
	David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>, 
	David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	James Houghton <jthoughton@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

btrfs_uring_read_finished() copies the data of an io_uring encoded read
to the submitter's buffers with copy_page_to_iter(). It runs as io_uring
task work, but io_uring may also run it with tw.cancel set from other
contexts when the submitting task can't run it: from a kworker when the
submitting task has exited (io_tctx_fallback_work()), or from
io_cancel_local_task_work() when a DEFER_TASKRUN ring is torn down.

In a kworker, current->mm is NULL, and the copy does not reliably fail:
the user half of the address space belongs to whatever mm happens to be
lazily loaded, if any, so the data may be written into an unrelated
process.

Don't copy the data when the task work is canceled, and complete the
command with -ECANCELED.

Fixes: 34310c442e17 ("btrfs: add io_uring command for encoded reads (ENCODED_READ ioctl)")
Cc: stable@vger.kernel.org
Reviewed-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: James Houghton <jthoughton@google.com>
---
 fs/btrfs/ioctl.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index ba239d0d1a6d..51ac911c8afd 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -4633,6 +4633,16 @@ static void btrfs_uring_read_finished(struct io_tw_req tw_req, io_tw_token_t tw)
 		goto out;
 	}
 
+	/*
+	 * If the request is being canceled, e.g. because the submitting task
+	 * has exited, this may run from a kworker or in a different task, so
+	 * don't copy the data to the submitter's buffers.
+	 */
+	if (unlikely(tw.cancel)) {
+		ret = -ECANCELED;
+		goto out;
+	}
+
 	if (priv->compressed) {
 		index = 0;
 		page_offset = 0;
-- 
2.56.1.987.g2ec0ab4260-goog

