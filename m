Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076347;
	b=oSd/IeOxPwoM+WNOkZ82x57JBoA3denFkMPD5QJkn2HcONh8DOzgQ0d4Aku80+VkfOTY
	 6AHtkcEBwuTXg0/uAT80ukQzMQ5RoFFcaeuIsF0Wt46MMRu5v2ugDsleZzYWQBzpgbXdP
	 iJqDQWrYUB1BDp6eUuAppkn6G31Tl2lvNZpeWXyc6+FFgA75M8dAxYfxykToMzaHgZRZw
	 bSHBFsAYZH6OR8JJlUTsrbW/zBDa3vSZUzpjbPjuXNQ1W+EuKZ3Nep80ZboSXHaVdRZY4
	 AZCGDnNmnWpbxbu+F+hGwgdhJ0pblbRfeJyI0DiH+H5stqyLJcFIRvtY1myms3i9MKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=m469ayxYB5a4intwB4VIVplvcha4BZoTpdeAd+CxaIw=;
	b=uj6AQru/x35IiuQcb0oADtshT4LolEokNOzcgOY8ERW6Wf4NEqaMmFPS4sNGx/gUU6RH
	 fO1u89jp5HljR1YARdsdl7+FFi82j0Fx1DJGk7w9LGQ1nqi5UW1ByhpJnTHdBcsNeJ3/9
	 TOcA21qdwzsWVtGuJz/FEK78LiIqUdLCndwZhf+Ovs4xbW2v77G/qSpF2OugBYZpPLPss
	 G3tGqiiRI/+hc+51H24O8i8r1Y4eGzY7U/zO5/nvGeBBo05m2xE1kx8KGwhkiJpQSTx2i
	 VUCI0GNnW23qtgeXG4n/DtapmuHW+LyKy5MNaZgK1PoyIvlEVvaY7mDkANEGcRbQnXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OQAnnz5W;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB8D0606A31A
	for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 22:05:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB8D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OQAnnz5W
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso553081f8f.1
        for <kvm@vger.kernel.org>; Mon, 30 Nov 2026 14:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796076345; x=1796681145; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=m469ayxYB5a4intwB4VIVplvcha4BZoTpdeAd+CxaIw=;
        b=OQAnnz5W3opiMqdvk3NcQZKboLpirILhNXVXAQcD/+yzMpg/Slpn4sU2atlE3WQZ+p
         IDxsqi1mTGHZQFO8BSaEZIf4sgrhOEER7i/O/Wr54tS+PgcUCiq0N5iRpT+874/pDyV/
         XJpRi27OGVMFb99FBjRtOCbfyQ6Un4x4k1cGpHRfNnzhu07v1LoRJCcEGwvRY4DsPDvP
         qcTqqwbG1VbBQBU9prZKqhBb+udpSbi8wiT9hwrCTsXAXtRCcs9dwsBBGCH9E+5FCdt5
         YjjH6Uy7EdckpQcnKDlepkRrRCv0+7wv5Q5lzLHzQnBipE+8OjUx1YYRaEQCxpXCqWne
         MG4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076345; x=1796681145;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m469ayxYB5a4intwB4VIVplvcha4BZoTpdeAd+CxaIw=;
        b=cp7l2dBnWLjrwbAaJkimlG+TPtEZzv8yj5JIOdwnnaaF9KhXHddDga6nVa4cOxuzZz
         PaEiWO+0oygKEF4jcnBxo7ZfiR9Y2RaXspaT/61yRHnwd7srUQlyt9Q0b5dHBoVHk2HJ
         w75J6ImXjTY/GLKDu82M8fDHqeqPrso/3Sy8U/sDARonv1uekaUFQpCfU0cX/P3k2JOe
         8+3RsVUqFLa2fWi5aB+NdotNhe8abNp+VU4+7YPidPxRSmk0VR6hL8GBeC2iEAlcKLP8
         bS+mwrrnaXgIlVQLvX5lHtbMZBeHdg3UeQPafYzyB9KADPrEoI/vnslqF3+FEwPzFF60
         1e6g==
X-Gm-Message-State: APuU4Z/opACaIzjpAkMUHCBXFKfg/sz3SijPORif+RfkT8ahH5VJpCtI
	j+MMi6wRYMskRF9h3vLvHeJ6S96HEi1wLkhpnECwye2aJ9C9rms4MedVr+8XyKFr
X-Gm-Gg: AZFdTZcvrlbBsXQl2afmgZckaQgIsTma67uflv5nEngYt4eiKKeR7JG4CPRVkIy9san
	7CTiZ11YlswTumRNiPZkAIVKpZx64EGKTJqMKxlYFP9EpQne3hB8Stf0dNsKp8ieRSabUBDyekS
	Bkv0BYXd23cmWkUoFrI6RJlG2xOQ/stieGuTZL4LcslJxwUF2BW6Ro1KByrzE7y1NxqZM9Y7O05
	nuGz9lEAi1DFJxZml4eLACtpoH6/ydyQ4oGIcSSY6P6YP5IMKDVRijT/NBlQSIEII+9nmBPTsC1
	ovL5KxKJa+i3aMWvdiW08XULXsGZVJQOqVD+8XtgMQKRuWb3R3YAhYz4gN1sX8XhAaZnTNx4qiA
	v/QhemNzMhJ86Wqo5mjmapYC0evMswlwk67Vj68I87YxC8NeUIVpnSBGSTO07p4MDPsG7OZ4wBP
	htS/r5f38bEs2ejv4lWqhq1wo7h0HVQm7lUNBS8xjmmYqxwwbHW+eqpNPaVEcsJ8nZW8m/iuYK2
	+9W/jUlA6VJOTPX5EHJWQzlfkQBjqk5OLCVjGle9G9jZWpjp2OVoO6IKVFewBppMY0x+BsvVrnG
	Eq/HooFWN08MF/v3bicVXb8uNH2kprI4CJrX8WZm9g==
X-Received: by 2002:a05:6000:4812:b0:4a4:f86e:d90 with SMTP id ffacd0b85a97d-4abb5db5c7fmr63303302f8f.52.1796076344793;
        Mon, 30 Nov 2026 14:05:44 -0800 (PST)
Received: from IsoOmenaM3 ([91.136.216.173])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm66304502f8f.4.2026.11.30.14.05.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 14:05:44 -0800 (PST)
From: Mika Tammi <mikatammi@gmail.com>
To: Will Deacon <will@kernel.org>,
	Julien Thierry <julien.thierry.kdev@gmail.com>
Cc: kvm@vger.kernel.org,
	Alexandru Elisei <alexandru.elisei@arm.com>,
	Mika Tammi <mikatammi@gmail.com>
Subject: [PATCH kvmtool v2 1/2] Set the VCPU affinity with sched_setaffinity() (for musl compatibility)
Date: Mon, 30 Nov 2026 23:05:42 +0100
Message-ID: <20261130220543.70217-1-mikatammi@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Commit 4c90ccf4c593 ("Correctly apply --vcpu-affinity to the VCPU
threads") creates the VCPU threads with pthread_attr_setaffinity_np().
That is a glibc extension, which musl doesn't have, so kvmtool no longer
builds with musl:

  util/util.c:221:23: error: implicit declaration of function 'pthread_attr_setaffinity_np'; did you mean 'pthread_setaffinity_np'? [-Wimplicit-function-declaration]

musl can only set the affinity of a thread that already exists. If the
thread that creates a VCPU thread did that, the VCPU could run before
its affinity is in place, and on arm64 KVM_RUN fails on a CPU that the
VCPU's PMU doesn't support. So have each VCPU thread set its own
affinity as the first thing it does, with sched_setaffinity(), which
kvmtool also used before that commit. As that commit intended, only the
VCPU threads get the affinity.

Give sched_setaffinity() the size that the CPU set is allocated with,
CPU_ALLOC_SIZE(NR_CPUS). The size passed until now, sizeof(cpu_set_t),
covers only CPUs 0-1023, and is larger than the set on riscv and mips.

Fixes: 4c90ccf4c593 ("Correctly apply --vcpu-affinity to the VCPU threads")
Assisted-by: Claude:claude-fable-5-2
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
v2:
- Give sched_setaffinity() CPU_ALLOC_SIZE(NR_CPUS), the size of the CPU
  set, instead of sizeof(cpu_set_t) (Alexandru)
- Patch 2 is new: it removes kvm_create_vcpu_thread() (Alexandru)

v1: https://lore.kernel.org/kvm/20261128061232.64870-1-mikatammi@gmail.com/

Tested with nixpkgs' kvmtool package at kvmtool master (4b4aceb1dae7).
The x86_64 builds with musl, dynamic and static, fail as above and
build with this patch, as do x86_64 and arm64 with glibc, arm64 with
static musl, and cross builds for riscv32, riscv64, powerpc64,
powerpc64le and mips64el. On 8-CPU x86_64 and arm64 hosts with
-c 2 --vcpu-affinity 2-3, the VCPU threads may run only on CPUs 2-3 and
the other threads that lkvm creates on all eight, with glibc and musl
alike and as with master's glibc build, and the guest boots. A static
musl lkvm on QEMU rv32 and rv64 KVM hosts boots a guest with
--vcpu-affinity 0.

With CPUs that can't be used, each VCPU thread now fails with
"sched_setaffinity: Invalid argument", where pthread_create() failed
before.

 builtin-run.c | 14 ++++++++++++++
 util/util.c   | 19 +------------------
 2 files changed, 15 insertions(+), 18 deletions(-)

diff --git a/builtin-run.c b/builtin-run.c
index f06231e..ac779a4 100644
--- a/builtin-run.c
+++ b/builtin-run.c
@@ -323,10 +323,24 @@ out_free:
 
 static void *kvm_cpu_thread(void *arg)
 {
+	cpu_set_t *affinity;
 	char name[16];
+	int ret;
 
 	current_kvm_cpu = arg;
 
+	/*
+	 * The thread sets its own affinity, before it runs the VCPU.
+	 * pthread_attr_setaffinity_np() could create the thread with it,
+	 * but is a glibc extension, which musl doesn't have.
+	 */
+	affinity = current_kvm_cpu->kvm->vcpu_affinity;
+	if (affinity) {
+		ret = sched_setaffinity(0, CPU_ALLOC_SIZE(NR_CPUS), affinity);
+		if (ret == -1)
+			die_perror("sched_setaffinity");
+	}
+
 	sprintf(name, "kvm-vcpu-%lu", current_kvm_cpu->cpu_id);
 	kvm__set_thread_name(name);
 
diff --git a/util/util.c b/util/util.c
index c4ee033..59855d6 100644
--- a/util/util.c
+++ b/util/util.c
@@ -210,29 +210,12 @@ void *mmap_guest_memfd(struct kvm *kvm, u64 size)
 int kvm_create_vcpu_thread(struct kvm *kvm, pthread_t *thread,
 			   void *(*start_routine)(void *), void *arg)
 {
-	pthread_attr_t attr;
-	cpu_set_t *affinity;
 	int ret;
 
-	pthread_attr_init(&attr);
-
-	affinity = kvm->vcpu_affinity;
-	if (affinity) {
-		ret = pthread_attr_setaffinity_np(&attr, sizeof(cpu_set_t), affinity);
-		if (ret) {
-			/* Set errno so the caller can call die_perror(). */
-			errno = ret;
-			/* kvmtool treats a negative return value as an error. */
-			return -ret;
-		}
-	}
-
-	ret = pthread_create(thread, &attr, start_routine, arg);
+	ret = pthread_create(thread, NULL, start_routine, arg);
 	if (ret)
 		errno = ret;
 
-	pthread_attr_destroy(&attr);
-
 	return -ret;
 }
 
-- 
2.54.0 (Apple Git-157)

