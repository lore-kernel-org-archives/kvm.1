Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480695;
	b=j6h9VJyncmJSircKffWjsCJul+WywkqhSVXVqL5dtDIzfprNUN6vr9fddJbAtS1rF26t
	 7zhwAKJ+hRM0rKGTuPGpZkFEfOGUuLgsvS5zFj6DhUkD2mQIe8VPPr/f5Ha2Nhfrw2U1l
	 cyMfbrTgc9y5AVFTZM2N7rDeipQOhGYK8H1p8kRQXN0gy4dslrfQP8b6dblI+zMARrMlW
	 N/wpjhaX8GY7NZ2meci9MlYmfrTQ0EHw/bx/fboaPy9isEfhHTsCLDQQiLVF0sQeaqJVS
	 NlCVEVhhJHrdOYCyBA25lzLmH3zs7v/ry8peQbRIZrd9+wiHkU1y19yTf8zv4sW0Y1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480695;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=unjNwDq3Jehz5iu+E2ZGPEMPbpc/uMAXjM0/zOPemnQ=;
	b=XetpfcbLoWn60PlUTvDHbct1JGph+7/hcSbcDbACpVZTLyibXNjY1O/ONMR5xbcoA4iV
	 0C1TOudR4KQ+i2aY6GF1UnXT8UjrQFc8nKAXgCLdpLQQucDVQUbqjfNI6fPMWkFVcwhPS
	 qftppDQO7gz/31A35rG/0w7jHzQbXcEmwbZJK8IeWqgrEAtsbgCEbfnVz+m88KwOypw9Q
	 NjG/GUstHZHuKcE1og5uYn5uYJZdXFaP1tHp9VI+hTEqimsu0uyEl8nHqCn4M6XZWxbjT
	 5IFeF9gM/+PBM+eyPGR6SEoQBPgqKAPK6dHy/rgH+VPd/okOFp6x5MfLjKz8jY1b62Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ncti-gba.cn;
	spf=pass smtp.mailfrom=ncti-gba.cn;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EDFE7606A31F;
	Mon, 28 Dec 2026 17:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDFE7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ncti-gba.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ncti-gba.cn
Received: from kevin-virtual-machine.localdomain (unknown [120.230.113.226])
	by ud-1 (Coremail) with UTF8SMTPA id MgGowEAWHhIoozJribcyAA--.60133S2;
	Tue, 29 Dec 2026 01:58:03 +0800 (CST)
From: zengwenzheng <zengwenzheng@ncti-gba.cn>
To: kvm@vger.kernel.org,
	pbonzini@redhat.com,
	seanjc@google.com
Cc: shuah@kernel.org,
	vipinsh@google.com,
	linux-kselftest@vger.kernel.org
Subject: [PATCH] KVM: selftests: Reject empty entries in vCPU pinning lists
Date: Tue, 29 Dec 2026 01:57:29 +0800
Message-Id: <20261228175729.1699372-1-zengwenzheng@ncti-gba.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:MgGowEAWHhIoozJribcyAA--.60133S2
X-Coremail-Antispam: 1UD129KBjvJXoWxurWUAFWxCw4xJr48tryfXrb_yoW5XrWxpF
	Z5G3sY9r48tF18Ja10vw1DXFWrt3sYkFW8JF45Wrn8C345XF48Xrs3Kayrur9xCFW0qay5
	A345uFs8uayDCaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvYb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8Jw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1l
	c2xSY4AK67AK6r4l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxV
	Aqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r12
	6r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6x
	kF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AK
	xVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07
	b2iSLUUUUU=
X-CM-SenderInfo: 52hqw4xhq2xvtqj60ulwlnwufdof0/1tbiAwMRAmsyEOwXJAAEsB

The -c option takes one physical CPU per vCPU, optionally followed by
a CPU for the main thread.  strtok() skips empty fields, so a missing
entry can silently change the CPU placement used for a benchmark.

For example, with -v 2 -c 0,,1 the parser assigns CPU 1 to vCPU 1 and
leaves the main thread unpinned instead of reporting the missing CPU
for vCPU 1.

Use strsep() to preserve empty fields and check each required entry.
Pass the remaining string, if any, to parse_pcpu() for the main thread.
Its integer parser already rejects empty strings and trailing data,
including extra comma-separated entries.

OpenAI Codex identified the issue and assisted with the patch,
commit message and test harness.  I independently ran the host-side
parser tests against both versions with 14 inputs.  The five lists
with empty fields are now rejected and the other nine results are
unchanged.  Full VM tests were skipped because /dev/kvm was unavailable.

Fixes: d886724ea81c ("KVM: selftests: Allowing running dirty_log_perf_test on specific CPUs")
Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>
---
 tools/testing/selftests/kvm/lib/kvm_util.c | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/tools/testing/selftests/kvm/lib/kvm_util.c b/tools/testing/selftests/kvm/lib/kvm_util.c
index b73a7bfe85..0017ee74c0 100644
--- a/tools/testing/selftests/kvm/lib/kvm_util.c
+++ b/tools/testing/selftests/kvm/lib/kvm_util.c
@@ -744,8 +744,7 @@ void kvm_parse_vcpu_pinning(const char *pcpus_string, u32 vcpu_to_pcpu[],
 			    int nr_vcpus)
 {
 	cpu_set_t allowed_mask;
-	char *cpu, *cpu_list;
-	char delim[2] = ",";
+	char *cpu, *cpu_list, *next;
 	int i;
 
 	cpu_list = strdup(pcpus_string);
@@ -753,22 +752,19 @@ void kvm_parse_vcpu_pinning(const char *pcpus_string, u32 vcpu_to_pcpu[],
 
 	kvm_sched_getaffinity(0, sizeof(allowed_mask), &allowed_mask);
 
-	cpu = strtok(cpu_list, delim);
+	next = cpu_list;
 
 	/* 1. Get all pcpus for vcpus. */
 	for (i = 0; i < nr_vcpus; i++) {
-		TEST_ASSERT(cpu, "pCPU not provided for vCPU '%d'", i);
+		cpu = strsep(&next, ",");
+		TEST_ASSERT(cpu && *cpu, "pCPU not provided for vCPU '%d'", i);
 		vcpu_to_pcpu[i] = parse_pcpu(cpu, &allowed_mask);
-		cpu = strtok(NULL, delim);
 	}
 
 	/* 2. Check if the main worker needs to be pinned. */
-	if (cpu) {
-		pin_self_to_cpu(parse_pcpu(cpu, &allowed_mask));
-		cpu = strtok(NULL, delim);
-	}
+	if (next)
+		pin_self_to_cpu(parse_pcpu(next, &allowed_mask));
 
-	TEST_ASSERT(!cpu, "pCPU list contains trailing garbage characters '%s'", cpu);
 	free(cpu_list);
 }
 

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.34.1

