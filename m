Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013381;
	b=NKp11RjgFnIotFj5HH990TZNw521GYUQqRAgvl7AwetiabWBZe1CJjpnUHUc/yMQg0lr
	 qqBxxuAz7QUPbThpsrb5If1xrexZZUVyvL1exD6ukVdugbvLm71M5FVw4MfHsbHiVP1Sj
	 zx6o6iGFN+P2KCkf0dxA5LM0OQHA7MuzOjlnUkVJLaJeZKe753cWQA6TX9jejhNBH7A9g
	 ZD+NpOEM70Wb86a4TdyTkDVtMlFglvlWVAtk35WJZyIk5EurZ3R7ydj55QCJ+gamr8VfB
	 neoL3yXJvugEh+4r84caFpQvzUsl7lmP/Yz+MOph4yIrQlMXDMAFaQ+IjyZR/hCKP/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=5NAe/hip9GiOWENbpVDSr1MwEbjF2UH5CAJPs4fOZpI=;
	b=GlEGsvkcYc2zQh6inLrYyFx30MbsYUuQvO2ZXn+YR2s5hJeqn+AJ5OvMcz/Mz0yeedxY
	 iNRyRa9La87hjGFBT2nVmokLuY2bfKb5UrAhXsr3dQqsoyQeLdTz2SJGCBmv73j0yh1g4
	 OeZrELDxSF68BidiS8TsmCxoPyIGVakZDCxOOwjRKhH0qEWT+foSInp8k5pBPmmVTiX0+
	 yZMVp2KBWlafTxuknlF21AyRWG978wGlr/8TaypgfOQUQWh4PAc5OqRBS3IEPcEzAKwT5
	 WQ3K+zcnIO/pM8Zho/eTzS2tf8bie4R+YJXX6AtNbfuvMPZPMYEmLo1Hw9B0eZZvVAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i0MyMNdQ;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F227606D540
	for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 18:23:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F227606D540
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i0MyMNdQ
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8632a144987so1296155a34.2
        for <kvm@vger.kernel.org>; Fri, 11 Dec 2026 10:23:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013380; x=1797618180; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5NAe/hip9GiOWENbpVDSr1MwEbjF2UH5CAJPs4fOZpI=;
        b=i0MyMNdQbeUJICKLC2eQlYMwNGJbbL0BiRsHlGgiGVB9Vs9+Z3Um06HRqrufZiCPHN
         68NkShGiJFIoIVZlmk3h8AMrg9dBToSpf0N7W11uRSCEKUsJwu5TPT8KGB9I54ukGJcE
         0Hq5GwuJxil5PxiOs2pcSmIaCljCIhJtbAGTmWaRQy+RFyvdPbCpO2XOCmeYW6gcU0bO
         rNS+CyMSZ2Pn4uczPIWzANDCN0AbaU5YAAe+BbE1GJBL+VJqcPPSKwjxUTvVloOUzmfI
         WNQKBGXO27N6HYcSror21MPaVGFZd616RGUcg99aMFAVeKC0arApCIHrMfJPjgZLkmYm
         my7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013380; x=1797618180;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5NAe/hip9GiOWENbpVDSr1MwEbjF2UH5CAJPs4fOZpI=;
        b=w68IJrSfN5TnIS9owk6Ko+dvWMe6ScCUYqxCXjP1qGC/KQp0A4ERBzg94oXeydGt1I
         vS+N8EZZGVHwhgk0/ewo+lgSO9QeP2mGBjzFcujyVmbAnhqC25HO7d4RvlHxwSqzYeUL
         OZhyOljGI6ZDIfsRVBFXf8AyVUUcqJwysD6zAd7z0QakS5fJkapkqSs/RgYHm1BBZEFz
         b6k1jPdCePLGZSj3zSVcaiWVUtDcnHjuVj976tO6Mi+WWSRMQFZNemonuZRXFKvcCThW
         OWFQHwfx7/6beY63wNSiwcYPmZuQ+mCF3T+SPb/9Xz0zmudimD/WySe1k1z9iE9JYzAv
         MziA==
X-Forwarded-Encrypted: i=1; AL+hErHncALrie9gdYDUuexE0OT5iVspB7ev3IyQip6ZvZF4J5Wyu+F6qZKQJsgueHARXiTbeS4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zsG0FZ2HsCSkKWnXiOoscKPqDw/C8K4f6qr2Ak5dIGDozQq1M
	CsOUvwGz2/Adw5G6Y0jcbkkBW9GjqtGwJxwMtinpNu+xJnZwBCNwLzkAq92q7iqEMixNEm0LyuL
	FttD20Tq1PQLWJ0ZDPSFixnHLAg==
X-Received: from iobhl14.prod.google.com ([2002:a05:6602:f0e:b0:9d3:b408:7991])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:2381:b0:4d6:90f3:74a2 with SMTP id 5614622812f47-57fc62fedcamr4154549b6e.45.1797013380309;
 Fri, 11 Dec 2026 10:23:00 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:25 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-19-coltonlewis@google.com>
Subject: [PATCH v11 18/31] perf/core: Prioritize kernel-owned pinned events
 when scheduling groups
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"

When scheduling event groups in visit_groups_merge(), pinned and
flexible groups are ordered by group_index (creation order). Normally,
kernel-owned pinned events such as the hardlockup NMI watchdog are
created at boot with group_index 0 and are scheduled ahead of userspace
events.

However, if the NMI watchdog is disabled and re-enabled at runtime
after a userspace pinned per-CPU event is already active, the
watchdog's group_index is larger than the userspace event's
group_index. When hardware counters are constrained (for example, when
PMU partitioning reserves counters for a guest and leaves only one
general-purpose counter for the host), the userspace pinned event
claims the remaining counter first and merge_sched_in() transitions the
kernel watchdog event into PERF_EVENT_STATE_ERROR.

Order per-CPU pinned kernel-owned events (is_pinned_kernel_event())
ahead of userspace pinned events in perf_event_groups_cmp() and
perf_less_group_idx() while leaving per-task kernel events (such as KVM
vPMU counters) and flexible groups ordered by group_index for normal
round-robin rotation.

Suggested-by: James Clark <james.clark@linaro.org>
Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 kernel/events/core.c | 34 +++++++++++++++++++++++++++-------
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index c8d78cc64e697..ea4a8878221b0 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -237,11 +237,18 @@ class_perf_ctx_lock_constructor(struct perf_cpu_context *cpuctx,
 
 #define TASK_TOMBSTONE ((void *)-1L)
 
-static bool is_kernel_event(struct perf_event *event)
+static bool is_kernel_event(const struct perf_event *event)
 {
 	return READ_ONCE(event->owner) == TASK_TOMBSTONE;
 }
 
+static bool is_pinned_kernel_event(const struct perf_event *event)
+{
+	return event->attr.pinned &&
+	       !(event->attach_state & PERF_ATTACH_TASK) &&
+	       is_kernel_event(event);
+}
+
 static DEFINE_PER_CPU(struct perf_cpu_context, perf_cpu_context);
 
 struct perf_event_context *perf_cpu_task_ctx(void)
@@ -1787,7 +1794,8 @@ static inline struct cgroup *event_cgroup(const struct perf_event *event)
  */
 static __always_inline int
 perf_event_groups_cmp(const int left_cpu, const struct pmu *left_pmu,
-		      const struct cgroup *left_cgroup, const u64 left_group_index,
+		      const struct cgroup *left_cgroup, const int left_kernel,
+		      const u64 left_group_index,
 		      const struct perf_event *right)
 {
 	if (left_cpu < right->cpu)
@@ -1830,6 +1838,13 @@ perf_event_groups_cmp(const int left_cpu, const struct pmu *left_pmu,
 	}
 #endif
 
+	if (left_kernel >= 0) {
+		bool right_kernel = is_pinned_kernel_event(right);
+
+		if ((bool)left_kernel != right_kernel)
+			return left_kernel ? -1 : 1;
+	}
+
 	if (left_group_index < right->group_index)
 		return -1;
 	if (left_group_index > right->group_index)
@@ -1845,7 +1860,8 @@ static inline bool __group_less(struct rb_node *a, const struct rb_node *b)
 {
 	struct perf_event *e = __node_2_pe(a);
 	return perf_event_groups_cmp(e->cpu, e->pmu_ctx->pmu, event_cgroup(e),
-				     e->group_index, __node_2_pe(b)) < 0;
+				     is_pinned_kernel_event(e), e->group_index,
+				     __node_2_pe(b)) < 0;
 }
 
 struct __group_key {
@@ -1859,8 +1875,9 @@ static inline int __group_cmp(const void *key, const struct rb_node *node)
 	const struct __group_key *a = key;
 	const struct perf_event *b = __node_2_pe(node);
 
-	/* partial/subtree match: @cpu, @pmu, @cgroup; ignore: @group_index */
-	return perf_event_groups_cmp(a->cpu, a->pmu, a->cgroup, b->group_index, b);
+	/* partial/subtree match: @cpu, @pmu, @cgroup; ignore: @kernel, @group_index */
+	return perf_event_groups_cmp(a->cpu, a->pmu, a->cgroup,
+				     -1, b->group_index, b);
 }
 
 static inline int
@@ -1869,9 +1886,9 @@ __group_cmp_ignore_cgroup(const void *key, const struct rb_node *node)
 	const struct __group_key *a = key;
 	const struct perf_event *b = __node_2_pe(node);
 
-	/* partial/subtree match: @cpu, @pmu, ignore: @cgroup, @group_index */
+	/* partial/subtree match: @cpu, @pmu, ignore: @cgroup, @kernel, @group_index */
 	return perf_event_groups_cmp(a->cpu, a->pmu, event_cgroup(b),
-				     b->group_index, b);
+				     -1, b->group_index, b);
 }
 
 /*
@@ -4042,6 +4059,9 @@ static bool perf_less_group_idx(const void *l, const void *r, void __always_unus
 	const struct perf_event *le = *(const struct perf_event **)l;
 	const struct perf_event *re = *(const struct perf_event **)r;
 
+	if (is_pinned_kernel_event(le) != is_pinned_kernel_event(re))
+		return is_pinned_kernel_event(le);
+
 	return le->group_index < re->group_index;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

