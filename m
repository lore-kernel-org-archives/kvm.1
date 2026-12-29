Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798571832;
	b=FEmJWKDVAudGJ2ijknoMMVpfJxEfngwZtvU9YEcygshqWX7WfA0NEMhThO2wW7tWGyx6
	 AZjaY1x8S/G3V50sy1vFoPZpHo3PTivfaBZoDD+Jg/I+JFC6Hi5nMVTzeT/ta/6eyoyfL
	 i7xunClDbS2jCmq58vTcrmNyq/EIT6aKxU6yj6X5pc6s25Q8AjmdfoocDQmrrARxV0Cu/
	 h61JA+ALi4oPW19fKbgEVodG1cLTFX/vKubZwjJfHdtzuutqth3rD+4zS8Gzy4/AeWs1v
	 ZPmBW+OBzz/sWr7h8pYG4fEFlU3GWfceqKH7rL8vXtBz6cdOxDnkh8njJhIqqhRNVsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571832;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SGek6Bjz5eZ4YKVG9svhkSlZ158fTfHYH8GfJrOFXtU=;
	b=LhcdxRfociSMY66FtqsQ80UANjpsaVu59nBwZjObGQw2dRMXvcTK2T8ulBazAGkYyJMJ
	 ovx42O/pus6+vzbxa/yhb6cxC7WSpTO8EwSXY56J77kGAfLvWCP+sqQr9EfVucCI1EKIs
	 K1IgR/ONqcvNNOKt1ENtNrKVrxRQJv+7EdnISjJE2vc2JsLnLKWB/M3BuamtMW9bSEbzE
	 Ux5Yegsf9V3PhDBR7zHCNCzNEY/5val50PKRU+CYhvBj81TW41Mgq7MrdPfyPlSCfPdRU
	 JT2r4Eu31fBUHZIeh0p+c2b/Gmw8Vwt1G8YSWElY991zsi98UOuKuaiPfai9/rHU7qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQ0xhOXl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3799606A6AE;
	Tue, 29 Dec 2026 19:17:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQ0xhOXl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 304F61F000DD;
	Tue, 29 Dec 2026 19:17:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798571832;
	bh=SGek6Bjz5eZ4YKVG9svhkSlZ158fTfHYH8GfJrOFXtU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OQ0xhOXlEXz44OQHw9AvNHjeD0d7fIYLtdS+G67o7uUmfqlROdD+qBMM1Qf/5c718
	 lGnigM1rcRhRWr5XU9X8z5GQDi2WRS4YR/1VGsowgO/sGRRyPesdyCOhu7YJhDiTrc
	 Y1CyY4X3Y5bhzRvgm2YDtA9sjrIL3XgeFDFU9uTXhEq5RdMHe2bySZwCvALqjRobzp
	 7w427nmdRm5mC/+bDIKy0iEoLsediMgAFhDsTSjUSu1OhN5fKI4Tgd/GFUHVTak94d
	 tPZ3NmE0jDh2BKef8fPcFkniFOQv1CM10cU7DF+9a0/GCqIawVncN9krAsip4B6hBt
	 7hxI1qKzUNzYw==
From: Yosry Ahmed <yosry@kernel.org>
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Jim Mattson <jmattson@google.com>,
	Zide Chen <zide.chen@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [PATCH 17/28] KVM: selftests: Replace kvm_pick_random_cpu() with kvm_pick_random_cpus()
Date: Tue, 29 Dec 2026 19:16:33 +0000
Message-ID: <20261229191644.694646-18-yosry@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261229191644.694646-1-yosry@kernel.org>
References: <20261229191644.694646-1-yosry@kernel.org>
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

Replace kvm_pick_random_cpu() with __kvm_pick_random_cpus(), which picks
up to @nr_cpus distinct random CPUs from a caller-supplied cpu_set_t
without mutating it, and kvm_pick_random_cpus(), which picks from the
current task's allowed CPU mask.

Update pin_task_to_random_cpu() and hardware_disable_test to use the new
helpers, eliminating open-coded sched_getaffinity()/CPU_CLR() loops.
Upcoming PMU selftests will also use these helpers.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 .../selftests/kvm/hardware_disable_test.c     | 14 +++------
 .../testing/selftests/kvm/include/kvm_util.h  |  9 ++++--
 tools/testing/selftests/kvm/lib/kvm_util.c    | 31 ++++++++++++++++++-
 3 files changed, 41 insertions(+), 13 deletions(-)

diff --git a/tools/testing/selftests/kvm/hardware_disable_test.c b/tools/testing/selftests/kvm/hardware_disable_test.c
index ef004afd74a53..715199e57f538 100644
--- a/tools/testing/selftests/kvm/hardware_disable_test.c
+++ b/tools/testing/selftests/kvm/hardware_disable_test.c
@@ -126,20 +126,16 @@ void wait_for_child_setup(pid_t pid)
 
 int main(int argc, char **argv)
 {
-	cpu_set_t allowed_cpu_set;
-	int s, r, cpu, i;
+	int cpus[NR_VCPUS];
+	int s, r, nr_cpus, i;
 	pid_t pid;
 
 	/* PowerPC PAPR L0 cannot guarantee 512 overlapping H_GUEST_CREATE from fork+SIGKILL. */
 	TEST_REQUIRE(!kvm_is_ppc_pseries_lpar());
 
-	kvm_sched_getaffinity(0, sizeof(cpu_set_t), &allowed_cpu_set);
-
-	for (i = 0; i < NR_VCPUS && CPU_COUNT(&allowed_cpu_set); i++) {
-		cpu = kvm_pick_random_cpu(&allowed_cpu_set);
-		CPU_CLR(cpu, &allowed_cpu_set);
-		CPU_SET(cpu, &threads_cpu_set);
-	}
+	nr_cpus = kvm_pick_random_cpus(cpus, NR_VCPUS);
+	for (i = 0; i < nr_cpus; i++)
+		CPU_SET(cpus[i], &threads_cpu_set);
 
 	sem = sem_open("vm_sem", O_CREAT | O_EXCL, 0644, 0);
 	sem_unlink("vm_sem");
diff --git a/tools/testing/selftests/kvm/include/kvm_util.h b/tools/testing/selftests/kvm/include/kvm_util.h
index 20358e4bf119a..a01ce2cffc1df 100644
--- a/tools/testing/selftests/kvm/include/kvm_util.h
+++ b/tools/testing/selftests/kvm/include/kvm_util.h
@@ -1301,7 +1301,9 @@ struct kvm_vcpu *vm_recreate_with_one_vcpu(struct kvm_vm *vm);
 
 void kvm_set_files_rlimit(u32 nr_vcpus);
 
-int kvm_pick_random_cpu(cpu_set_t *possible_cpus);
+int __kvm_pick_random_cpus(const cpu_set_t *possible_cpus, int *cpus,
+			   int nr_cpus);
+int kvm_pick_random_cpus(int *cpus, int nr_cpus);
 
 int __pin_task_to_cpu(pthread_t task, int cpu);
 
@@ -1313,11 +1315,12 @@ static inline void pin_task_to_cpu(pthread_t task, int cpu)
 	TEST_ASSERT(!r, "Failed to set thread affinity to pCPU '%u'", cpu);
 }
 
-static inline int pin_task_to_random_cpu(pthread_t task, cpu_set_t *possible_cpus)
+static inline int pin_task_to_random_cpu(pthread_t task,
+					 const cpu_set_t *possible_cpus)
 {
 	int cpu;
 
-	cpu = kvm_pick_random_cpu(possible_cpus);
+	TEST_ASSERT_EQ(__kvm_pick_random_cpus(possible_cpus, &cpu, 1), 1);
 	pin_task_to_cpu(task, cpu);
 	return cpu;
 }
diff --git a/tools/testing/selftests/kvm/lib/kvm_util.c b/tools/testing/selftests/kvm/lib/kvm_util.c
index b73a7bfe85312..3e781a95d2c53 100644
--- a/tools/testing/selftests/kvm/lib/kvm_util.c
+++ b/tools/testing/selftests/kvm/lib/kvm_util.c
@@ -721,7 +721,7 @@ void kvm_print_vcpu_pinning_help(void)
 	       "     (default: no pinning)\n", name, name);
 }
 
-int kvm_pick_random_cpu(cpu_set_t *possible_cpus)
+static int __kvm_pick_random_cpu(const cpu_set_t *possible_cpus)
 {
 	int target_idx;
 	int nr_cpus;
@@ -740,6 +740,35 @@ int kvm_pick_random_cpu(cpu_set_t *possible_cpus)
 	return -1;
 }
 
+/*
+ * Pick up to @nr_cpus distinct random CPUs from @possible_cpus into @cpus
+ * without modifying @possible_cpus, returning the number of CPUs picked.
+ */
+int __kvm_pick_random_cpus(const cpu_set_t *possible_cpus, int *cpus,
+			   int nr_cpus)
+{
+	cpu_set_t mask = *possible_cpus;
+	int i;
+
+	for (i = 0; i < nr_cpus && CPU_COUNT(&mask); i++) {
+		cpus[i] = __kvm_pick_random_cpu(&mask);
+		CPU_CLR(cpus[i], &mask);
+	}
+	return i;
+}
+
+/*
+ * Pick up to @nr_cpus distinct random CPUs from the task's allowed CPU mask
+ * into @cpus, returning the number of CPUs picked.
+ */
+int kvm_pick_random_cpus(int *cpus, int nr_cpus)
+{
+	cpu_set_t mask;
+
+	kvm_sched_getaffinity(0, sizeof(mask), &mask);
+	return __kvm_pick_random_cpus(&mask, cpus, nr_cpus);
+}
+
 void kvm_parse_vcpu_pinning(const char *pcpus_string, u32 vcpu_to_pcpu[],
 			    int nr_vcpus)
 {
-- 
2.98.0.rc2.307.g244b56dba8-goog

