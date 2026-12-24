Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798095048;
	b=BUIAhmkX2/kUdi2qqQhLzCefG19wE4Q/PR0kumZETcBE3MqwzsEqxwDBWZTphGG+iM/4
	 nrRvPtUZXRrR8N9L4eXFP0AFHsK5L8eYR3Ko5uGlPqtPXeX5UkotlS6VWRA52ejRx8GYa
	 abRsjf38PBMTnqxJsplBe7WsXlH/+ssBagp6Nw8dr4k25uuSx1xSU2MlxM9wZqdJ0i0hj
	 9v/Jx0GhtIsOmjMFJxF0dKFyKyCl/tNiJ+opSH77AHwKqlFj9zUBfoZKHQb4aAlmZxJyh
	 fPE/uBWbIpEOBXGysC8iEX19uwRxmDfNn4m7Iu4edkkjM0VXUUJAycbdsEATUVtQgQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095048;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qpNMfM5kF5f5j2qfn33jaM7yRfZIfLssGRkEERjB4QQ=;
	b=mGZW8hhJNdKNYiq9kLPWCkudvfEfAHn0I/lfp21QRGOgeZ81nqEddrwJ/LQeetf+t/o/
	 JjyxqrwHRi4Y7Mw/mPstudUfC4xsJPRGc9gpXOF9u/iarHekqreJkFPnthssuBBEnoSpa
	 H2jbFf5cHUO2GipLWooXd5cz6+v1E1cTy6VLFJBRBzEEp6Apbvvo9jlxHiMOg9zBCiwxj
	 tsKZxbBwElao3jfVq9hw7hl5LX4hgIXl0gKUFq2uKxwT6BHT692rouhQeVcFQmOFtvhuG
	 vWvkJKyxVF95NE9//BBBVt+nzJfEZIai9P6UQtk8QaY3flNRl1p4vh3h7WLtpNtyDpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ve5SryOQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5207A606A31A;
	Thu, 24 Dec 2026 06:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ve5SryOQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798095047;
	b=nz3WTa0UcNZ3EX43EXPbRUl10lKrsGVYdgCSfjKeYr7cKOyzXAIM20TS5JOqY1y1pDyH
	 ofVZmKUQJW9OUTjJwpYrk9TO9taIYUAcMahoiBw4SR/7sfDLH2hFNarJAr4PgcbLzb5Xe
	 YU0v0n0BAEzr99pXXGtvdZKN+g2wwOCgNAjjA1h6+UXzpjTTjjm6mclQ5b7aQfC6NgMlH
	 0Vmbj6irvr5C3yGIwWuBIVIs++hGxmPeoeZt6si6Mss2foVyxiW9jE35QjI7/Sy//O2Zc
	 mP7MYHiYbJZCn0DMcMMdEdM6LKzub9E7H2Y0Y6w+Jg4xOY62KFimohDD1GsvH26goVg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095047;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qpNMfM5kF5f5j2qfn33jaM7yRfZIfLssGRkEERjB4QQ=;
	b=GCbloLYFf8SMIi7jZxJpDOJWQ8Bvolo+gdeEgYioxY4eF+4D35vWx3RocSDa2p+UHSpR
	 WuZ2NZg7sBB2MuXxkBzwlhwgA05YxF4H0s9jrI7hsnrDnzYsjC/MqUGwJx6eAsZ4i/2Z0
	 A5aGbEso4Z5gaG5lMxP31SuHkIwJwT0TyA4mNiWY7rt8Pxc2OLATLDuC2maz+JSRqJSA4
	 Nlu8ZazuQh2Gb4Z9LA63ORKryCE06DOntLJruZD8JDbTamax9KNg+AgByqWe9+EyfPX4d
	 GA8ImHskWSd20bwnIIg0gmhqKYvNdxlJA3eylllnNYsqa/xtG1rbCJLGRri3xOFZUPA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 395E91F000D9;
	Thu, 24 Dec 2026 06:50:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798095047;
	bh=qpNMfM5kF5f5j2qfn33jaM7yRfZIfLssGRkEERjB4QQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Ve5SryOQOABn6w4w/517ryZ2g5mh00Q8NbhL52rckYTUZFRYP5uGL4OtQkOULJ8vH
	 EacZgH7mUxbuUora0a8hDPiu8m/dz3JEoTsNqVy16IjO1LiUJS6QZ3BvwL4Rdu+8Ki
	 Ht9L8sT2rv0mC7y/nS5MJiyh2fL2W2bYzFfZSohgzlo7aiaYlJanu6WLS7ux/0bA7x
	 IC/CHLO/8CXOMS05mrpOXP41LyRBrtHRssfTqgKfjFYMQfeJtAoDtHQotT4w1s5WNx
	 0iLPgxJDhkP1bQwOWgx7y2MAtOWqUkzX06g0r29J8T821Q9u8EWLJuYK3ANNRs/fn1
	 FA6JAmO3/q3oQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B758D573B9;
	Thu, 24 Dec 2026 06:50:46 +0000 (UTC)
From: Yihan Yang via B4 Relay <devnull+yihany5.illinois.edu@kernel.org>
Date: Thu, 24 Dec 2026 00:50:34 -0600
Subject: [PATCH] KVM: Flush the pending dirty ring batch when bailing on a
 signal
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
Message-Id: <20261224-k262-v1-1-ea98a5ce3d37@illinois.edu>
X-B4-Tracking: v=1; b=H4sIALnALGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMT3WwjMyPdZBNTE5Mk45REQ4skJaDSgqLUtMwKsDHRsbW1AKPduTp
 WAAAA
X-Change-ID: 20261224-k262-c4544b3da18b
To: pbonzini@redhat.com
Cc: kvm@vger.kernel.org, seanjc@google.com, stable@vger.kernel.org, 
 Yihan Yang <yihany5@illinois.edu>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798095046; l=5132;
 i=yihany5@illinois.edu; s=20261202; h=from:subject:message-id;
 bh=rlVs8MrjwIuFH2/D/hnovbpm5/PvJ9oNNV0R0RNEV9E=;
 b=xkPGHTMUeqC4CIT5k5RMs/7l5zVEA/cRd2y07pM86NwjllLuXOn+BxKHHlTH4kt04jabD05ZX
 1IpU6vm23d5BEFKmYRUaHiMGDLDK3yAX+6Va3deHaNpaAbRyiGwu3Vn
X-Developer-Key: i=yihany5@illinois.edu; a=ed25519;
 pk=ARRu2uE58lMxOa0a0T9PhX70oHN1wkRQMsWDfHrM3tE=
X-Endpoint-Received: by B4 Relay for yihany5@illinois.edu/20261202 with
 auth_id=1716
X-Original-From: Yihan Yang <yihany5@illinois.edu>
Reply-To: yihany5@illinois.edu
Content-Transfer-Encoding: 7bit

From: Yihan Yang <yihany5@illinois.edu>

kvm_dirty_ring_reset() consumes a harvested entry (clears its flags,
advances reset_index and counts it in *nr_entries_reset) before the
entry's gfn is re-protected: gfns are collected in a batch, and the
batch is passed to kvm_reset_dirty_gfn() only when the next entry
cannot be merged into it, or by the final flush after the loop.  The
last batch is therefore always left for the final flush.

Commit 49005a2a3d2a ("KVM: Bail from the dirty ring reset flow if a
signal is pending") added a "return -EINTR" at the top of the loop.
That return skips the final flush, so if a signal is pending once at
least one entry has been consumed, the gfns in the current batch are
never re-protected, even though their entries are already marked
invalid and included in the count.  kvm_vm_ioctl_reset_dirty_pages()
then returns that count to userspace, which has no way to tell that
some of the entries it harvested were not reset: their flags are
already 0, and the -EINTR itself is not passed on.

Documentation/virt/kvm/api.rst says that after KVM_RESET_DIRTY_RINGS
"the kernel will reprotect those collected GFNs", and VMMs rely on it:
the page contents are read after the reset, and later writes are
expected to show up in the ring again.  For the dropped gfns the SPTEs
stay writable (or, with PML, keep their Dirty bit), so later guest
writes to those pages are not pushed to the ring until something else
write-protects or zaps the SPTE.  A VMM doing live migration can
therefore miss dirty pages and send stale page contents to the
destination.

Break out of the loop instead, so that the final flush handles the
pending batch, and return -EINTR after it.
kvm_vm_ioctl_reset_dirty_pages() still stops at the first ring that
returns an error and still returns the number of entries that were
consumed; with this change, every one of those entries has also been
re-protected.

Not changed here: if the signal arrives before all harvested entries
are consumed, the ioctl returns fewer entries than userspace harvested.
The remaining entries stay harvested and are reset by the next call,
so nothing is lost, but a VMM that requires the count to match what it
harvested (QEMU asserts this) still fails that check.

Found by checking the dirty ring reset, extracted to user space and
ported to Verus, against the property that every entry counted by the
reset has been passed to kvm_arch_mmu_enable_log_dirty_pt_masked().
In the extracted code, a signal arriving after some entries were
consumed left their gfns without re-protection; with this change no
consumed entry is left out in the same tests.

Tool use: this problem was found, and this patch and its changelog
were drafted, by an AI coding agent (Claude Opus) with the user-space
checks described above.  The patch was compiled and checked with
checkpatch.pl.

Reproduced in a VM (QEMU TCG, nested SVM; not real hardware): an L1
kernel at b40f3b02 runs KVM (kvm_amd), with npt=1 and npt=0.  A
stress test that dirties 512 pages per pass for 90 s while sending a
signal to the resetting thread about every microsecond saw 20 to 81
interrupted resets per run, and in every run guest writes in later
passes went unlogged, starting after 1 or 2 interrupted resets.
Without signals no write was missed.  With this patch, runs with 44
and 43 interrupted resets missed none.  These numbers come from this
artificial signal rate under TCG and say nothing about how often a
real VMM hits the window.

Fixes: 49005a2a3d2a ("KVM: Bail from the dirty ring reset flow if a signal is pending")
Cc: stable@vger.kernel.org
Signed-off-by: Yihan Yang <yihany5@illinois.edu>
---
 virt/kvm/dirty_ring.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/virt/kvm/dirty_ring.c b/virt/kvm/dirty_ring.c
index e8ea7b1fe..fbd0c55c7 100644
--- a/virt/kvm/dirty_ring.c
+++ b/virt/kvm/dirty_ring.c
@@ -126,6 +126,7 @@ int kvm_dirty_ring_reset(struct kvm *kvm, struct kvm_dirty_ring *ring,
 	u64 cur_offset, next_offset;
 	unsigned long mask = 0;
 	struct kvm_dirty_gfn *entry;
+	int r = 0;
 
 	/*
 	 * Ensure concurrent calls to KVM_RESET_DIRTY_RINGS are serialized,
@@ -136,8 +137,14 @@ int kvm_dirty_ring_reset(struct kvm *kvm, struct kvm_dirty_ring *ring,
 	lockdep_assert_held(&kvm->slots_lock);
 
 	while (likely((*nr_entries_reset) < INT_MAX)) {
-		if (signal_pending(current))
-			return -EINTR;
+		/*
+		 * Don't return directly, harvested entries that were already
+		 * consumed may still be pending in the current batch.
+		 */
+		if (signal_pending(current)) {
+			r = -EINTR;
+			break;
+		}
 
 		entry = &ring->dirty_gfns[ring->reset_index & (ring->size - 1)];
 
@@ -227,7 +234,7 @@ int kvm_dirty_ring_reset(struct kvm *kvm, struct kvm_dirty_ring *ring,
 
 	trace_kvm_dirty_ring_reset(ring);
 
-	return 0;
+	return r;
 }
 
 void kvm_dirty_ring_push(struct kvm_vcpu *vcpu, u32 slot, u64 offset)

---
base-commit: dac9b004693f68b02a2848ead4a70c190233fdb2
change-id: 20261224-k262-c4544b3da18b

Best regards,
-- 
Yihan Yang <yihany5@illinois.edu>


