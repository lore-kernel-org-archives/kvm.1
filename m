Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798176998;
	b=yp7Pk5tlK8QKLE9hwoI7YfBK9W+yinASwy6ahl5exn1sqpRK4bTsfATHWlaWQFI2ypIj
	 nAB7H+QF//j7Nyeqc5kE/7dfvhBoqAU6hgfpvUxFk0fy2NwLeL3qnSiO6q8mZVikrPrsb
	 ILxqRzh5deDDCLOXYuPA62lkOQAiGRoVceOErx/Jq1WnFb3pX7TNK1w4iB7mu5G5TDfFk
	 PMkoX8pKXuIPzujyjF31o+J2a181TcTJ2+oJHSLNrMcYriR/+bPVMlHe+wdm9RKgtJ0a7
	 ZAjNn8kRFxgJDARRia1BZ126MxCaiJyx8JosfHmTdrMMYiuVAI+kc98ygJB8Q8YZK8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798176998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eX6DZVDLuH2SoeQsMpXTcFC4diSMmvfSRksdAEw/qrY=;
	b=E1azLtwbei0vQ614B/kCVn+/DmoSIenLrdExJkwl1vBY8xlKe3ZpJ6MJj98sF2gqwHoS
	 dIhiPuPpBfoNrOe5G0mqt6jBNCvZQLt4xkh1casVTjYILyNgxjhK+03PQT5YZAl/H7grg
	 eOL3U+oVakqDgeEffZA4SO1PCD5a/fEFu5/Y2PDDheD5hcYQHVEK80OE67fJk6eoSe1c7
	 CKLPGvpwKIFv3zWLh5pooeccHyMC5VmKToc2h9ZZTKsXnQEdyqRME2rkBu9h1uuWtTcMj
	 wI6XlAos+Kh9N4iqXXxlQXZllKXjWQhhZ1J08IIwYCXrWsONthkA6mbXtvBssKCRxng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AA/Q8I4/";
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2371A606A31F
	for <kvm@vger.kernel.org>; Fri, 25 Dec 2026 05:36:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2371A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AA/Q8I4/
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1ca3adc79c1so99924c88.1
        for <kvm@vger.kernel.org>; Thu, 24 Dec 2026 21:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798176997; x=1798781797; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eX6DZVDLuH2SoeQsMpXTcFC4diSMmvfSRksdAEw/qrY=;
        b=AA/Q8I4/o3MqbbbxSQSuFdLPRRjmEjjOvHm+yozS6avPIGi5BMV93ptpD+PxF2DxJE
         yu9SLQwcoO6wxB/60ZxOx1nU64zhOcbbB8dBoPTWLRQvr4IF6NQqSBEQD6MM8Vur/qIy
         hz6LAszwn2I4LcRfQm0MFfTz7InVZnYmsv6B6/DOEehJUsQ4FEKgnZcyarnYlte5mLD8
         183pFdi1/YrRKho7IcVj7gkJEHf4IsEWqyJrRr0+9PRq2xN8n+EBaZPNBJ8qdgiKTeOQ
         c7evrKEzbtgdxU1IypcmjWguTxFF6L0sUblEbJeNqQq19MyRNN7wOkVtWvYZ+/LxwnYp
         mKtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798176997; x=1798781797;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eX6DZVDLuH2SoeQsMpXTcFC4diSMmvfSRksdAEw/qrY=;
        b=LQYmcMd3X9Euof8A20tlrpWTwkCJkl+icBttFeZMc4+sWdnk/8p+f/21pLCpeRygQ+
         kei9a9WKolHhvwxB8wArwnwUqaj8auoacrs5xmTPgKs9M+W3yHcCF8yUzccGHwwn/JzU
         c0Zo0yi9DJtVqNA47e11vGnwTpq86ZLtwLmFufeO5ftYiMb3zkM726R76KYXeN5v55by
         xVkxvjkmEzEP2z7Czzv4aaBQq3V1zz46uStM3sAs7l4zDMKRDcQ1g59oI1OnF+aX4qSm
         dm3r0alCUe/Rp6IIaqLjmhkO8VnRYffcMXFM4WNrge2w6tKaRLefn4gXa3Rig2G1rP4a
         zMlQ==
X-Forwarded-Encrypted: i=1; AL+hErGA8UPWwsLOv2+TAiNcYRS1/EZhWzqlJ8TWoAdEtjfEcwkEBlAQv9a0uqqFn7GDkVkSD7g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHxfilHnJ8J5uH2e7xJI5EJh/7CktVaZ/c9CcktHvYD7z1koDY
	xMwg7VzAMe/sCDYOefZ6PbIp1GWkxiTPUs8SDuRB2vLxKmfLBMBr/zspuuTXxnurDdg=
X-Gm-Gg: AZFdTZfddO2i+OwMIOQPNnDNDiSQ0krb1yZaSK5syM+xy9e3eClmmvd7IrF3HN97iU9
	a/D3WhtnbUiG6qA5WT1xMeRI7jpUV2DYJHXuCbHlaI8LCwTCMQNsr2EFradjzmyJZELBO67iTSp
	8IAKPLdN96NNZI340BvA3ZfX5GBZwo2teT2420pFNzrgUqozCd96oCH2uVRBLAJT8BYEVEh6Wwc
	742GgiE80Qe40voHDs8fw98MgLcl7RQeiruomkT0vfmfi4OFBCGumI+n47doHsIWY2cezS0ZfFy
	G9NwHkLv+E17/Kazu9qNRsj50VO6EB2C+tz6Ohldnu6eIPW/sI3CZ0vu4B4+DgWaOG6YFaHFIyU
	7hSCe5BvDrGyMOnKGOsIyMuJvI0um14R8OvBptgxGgIdpD7wVll07vi9AE7j8ypQ2JkHsLvszP3
	u7fTvEh4yKu1gp/QHgwSHwXrUjxgg8FYzMrj+sN+9HurLu9ZRx6R/Ch1+Ql5APXX27NUuiP29wH
	Cl2w+YXjG6PNpeW3NFzJBBsQvs91hGEeMtvkJ7jx4MYafDWzvr5vDdvisrlsWABdAnUtHYbt8eq
	FQcjp8s3NyeqRJLqnLnDtDxe2O0XScGTRUcMpfjGN/9nXr4LXh6p6rlme7oreCMyC9Pl9CKc32u
	4RaTPO3v6RQ/HWLH9
X-Received: by 2002:a05:701a:cb8d:10b0:1bb:9de0:25b5 with SMTP id a92af1059eb24-1c9b96ce48amr12927374c88.2.1798176996959;
        Thu, 24 Dec 2026 21:36:36 -0800 (PST)
Received: from localhost.localdomain ([2401:4900:8839:22c:d5f5:895d:c31:3494])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm54190440c88.13.2026.12.24.21.36.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 21:36:36 -0800 (PST)
From: Tuhin Nandi <tuhin.nandi427@gmail.com>
To: Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>
Cc: Shuah Khan <shuah@kernel.org>,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH] KVM: selftests: Size vCPU stats fd array by number of vCPUs
Date: Fri, 25 Dec 2026 11:05:14 +0530
Message-ID: <20261225053514.44646-1-tuhin.nandi427@gmail.com>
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

Allocate vcpu_stats_fds with max_vcpu entries instead of max_vm entries.
The array is indexed by vCPU and is reused for each VM, so running
kvm_binary_stats_test with more vCPUs than VMs writes past the end of the
allocation and corrupts the heap.

The default configuration isn't affected as it uses four VMs with four
vCPUs each, but passing the number of VMs and vCPUs on the command line can
crash the test, e.g. with one VM and 32 vCPUs:

  # ./kvm_binary_stats_test 1 32
  TAP version 13
  1..1
  ==== Test Assertion Failure ====
    lib/kvm_util.c:2398: false
    pid=89 tid=89 errno=9 - Bad file descriptor
    (stack trace empty)
    Unexpected SIGSEGV (11)

Found, fixed and described with the help of Claude Code, an AI coding
assistant.

Fixes: 47d1be8a78fb ("KVM: selftests: Verify userspace can create "redundant" binary stats files")
Signed-off-by: Tuhin Nandi <tuhin.nandi427@gmail.com>
---
Tested on arm64 only, in a QEMU TCG guest with EL2 enabled, running
an Ubuntu 6.8 kernel. With the fix, both the default configuration and
"1 32" pass. Without it, the default passes and "1 32" crashes as above.

 tools/testing/selftests/kvm/kvm_binary_stats_test.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/kvm/kvm_binary_stats_test.c b/tools/testing/selftests/kvm/kvm_binary_stats_test.c
index b7dbde9c0843..e0b8d48b1704 100644
--- a/tools/testing/selftests/kvm/kvm_binary_stats_test.c
+++ b/tools/testing/selftests/kvm/kvm_binary_stats_test.c
@@ -220,7 +220,7 @@ int main(int argc, char *argv[])
 	 * Not per-VM as the array is populated, used, and invalidated within a
 	 * single for-loop iteration.
 	 */
-	vcpu_stats_fds = calloc(max_vm, sizeof(*vcpu_stats_fds));
+	vcpu_stats_fds = calloc(max_vcpu, sizeof(*vcpu_stats_fds));
 	TEST_ASSERT(vcpu_stats_fds, "Allocate memory for VM stats fds");
 
 	for (i = 0; i < max_vm; ++i) {

base-commit: dac9b004693f68b02a2848ead4a70c190233fdb2
-- 
2.43.0

