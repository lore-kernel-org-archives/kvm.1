Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373621;
	b=JxOL0jr624iKg2onCY6F153L5LyUIMYHbM80VJWwJKPCOft7i/PcA7jwgmgW0R98U5Ax
	 boEx5G/Tf+480IEpct1sGHjkFX7Iqy9mny5XKGDp/3l4VA8gL1FNYBET9mwOb6gYvRMqT
	 x5rwuFTDZaLcM1TDqgf9M0J5uY8FHvZpxuer7i/GMUawpCpvqyoxqkx/yt1p5yEXdOM95
	 FZDaVjXUzLYc6MQTWVB0IHSJpRJYk21qWxfH7ktXURmJFZ4uIsF54FmfA/9G3qVUlqKAo
	 xEm9cYOJbIzkApcZLfKGqZhI6GVXrztKdlqh1GM3sTzj2ufqHJiGZiWEUowbTjrwniQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373621;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=S+u6YcxEMi4W/T4ROZwKa5gSV/tLV4GmbCihwi/rT+8=;
	b=OH8rOC7ilWsi/rO2T2HRr8J/ozTYP00lnsjSWdOHgQpknjEAAtUyvdnnNHGIyITQ2caL
	 hbcvqhgqCnZlEUjCIkuJTnLTH7mfC9D/V6QIZo1AaoHKNXcXYEVN86wvXNYIykx112/9C
	 CesDmEcaQOUCFe1L2FEY9VqxCRUDJRCgiq0ORvQ7EsmT1mEdjzU+MuX/8TP5LpHFzrGBS
	 ov9u9stZ3igiMnWK/E7nKwGUsNETL+tpH4HKzpzcv8R5huO5zWO2T1fI6Yk2pE3AvzmJS
	 e7erT8PjgfqmpbAABmZLlXfEMiYdrllEXi9aBWLvfd19b+3jBAiV4xZ82ZKm8bkDV2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=enNTIpw7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEFA606A31D
	for <kvm@vger.kernel.org>; Tue, 15 Dec 2026 22:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=enNTIpw7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 522CA1F00936;
	Tue, 15 Dec 2026 22:26:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797373620;
	bh=S+u6YcxEMi4W/T4ROZwKa5gSV/tLV4GmbCihwi/rT+8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=enNTIpw7jGLxu/wXUuS7arV4n99imVJRSo3zza3uVjRDi0hpiO4A0azhsKJd7X4Ga
	 I/zvp7EqPxwvL8s5DTwioyP9Cy73nQAiKeQKpzWAMdPdur7LNtkEulsJVVmNZBgksf
	 VxG7fJnZSoD1uOEviCRgQrPzvCNRCU1ZfhjjDfa61HZBCARYr0mrmXSOnjf3P/0iZY
	 cqcBzoNEIQ8oZJgljyDadltnEUq9euOvIcmnKOCwFiTuPydkuFu5aM5/Z+fuUWO0Py
	 BOqc9og+ZqSPBXjVxt1BvEiHU09kpCaLT7amd+oGXSRGdSLlYD3aZNdIhyv0HInlC3
	 RspD8TwHsmHXA==
Date: Tue, 15 Dec 2026 16:26:55 -0600
From: "Serge Hallyn (AMD)" <sergeh@kernel.org>
To: Peter Xu <peterx@redhat.com>
Cc: Tony Lindgren <tony.lindgren@linux.intel.com>,
	Kishen Maloor <kishen.maloor@intel.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Artem Bityutskiy <dedekind1@gmail.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Fabiano Rosas <farosas@suse.de>, Jon Grimm <Jon.Grimm@amd.com>,
	Pankaj Gupta <pankaj.gupta@amd.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oliver.upton@linux.dev>,
	Steven Price <steven.price@arm.com>,
	Anup Patel <anup@brainfault.org>, Samuel Ortiz <sameo@rivosinc.com>,
	Jakub =?utf-8?B?UsWvxb5pxI1rYQ==?= <jakub.ruzicka@matfyz.cz>,
	=?iso-8859-1?Q?J=F6rg_R=F6del?= <joro@8bytes.org>,
	Vishal Annapurve <vannapurve@google.com>,
	Elena Reshetova <elena.reshetova@intel.com>,
	Kai Huang <kai.huang@intel.com>,
	Mika Westerberg <mika.westerberg@linux.intel.com>,
	Peter Fang <peter.fang@intel.com>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Xiaoyao Li <xiaoyao.li@intel.com>,
	Xu Yilun <yilun.xu@linux.intel.com>, kvm@vger.kernel.org,
	David.Kaplan@amd.com, Mathias.Brossard@arm.com, tycho@kernel.org,
	"Adam, Mahmoud" <Mahmoud.Adam@amd.com>
Subject: Re: TDX migration model
Message-ID: <ayG-r7pAhX91iPcX@shallyn-amd>
References: <85f899cd277b2188cd4b33f8f21b206fa2ff6f6f.camel@gmail.com>
 <auyx8C67zCnbPpuL@hallyn.com>
 <c77156d1-5a47-4a93-a18b-392081fad3ff@intel.com>
 <avF6DcmdoGeWeRxg@tlindgre-MOBL1>
 <avJGEYIohYUN9l10@shallyn-amd>
 <avKolvbIuZj-aLD-@tlindgre-MOBL1>
 <av8F-DwJnTkSeYsz@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <av8tLIFEpHgluthp@shallyn-amd>
 <av8xlXjzeRvz2Exu@zhexu-thinkpadt14gen5.rmtcaon.csb>
 <axcHXzfFlughh-Iw@zhexu-thinkpadt14gen5.rmtcaon.csb>
X-Mailing-List: kvm@vger.kernel.org
List-Id: <kvm.vger.kernel.org>
List-Post: <mailto:kvm@vger.kernel.org>
List-Help: <mailto:kvm+help@vger.kernel.org>
List-Subscribe: <mailto:kvm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:kvm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:kvm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axcHXzfFlughh-Iw@zhexu-thinkpadt14gen5.rmtcaon.csb>

On Mon, Dec 07, 2026 at 02:22:07PM -0500, Peter Xu wrote:
> On Thu, Nov 19, 2026 at 12:27:49PM -0500, Peter Xu wrote:
> > > Is there a draft repo/branch where we could look at the current state of
> > > the 'handshake' feature?
> > 
> > Nop, I can copy you (if I'm gonna write it..) when sending, current plan is
> > before end of the year.
> > 
> > Hopefully it shouldn't be anything complex. My current expectation is the
> > migration thread should own the main iochannel (for bi-directional IOs) for
> > a short while because the handshake needs talks back and forth, and it
> > should forward the return path channel only until handshake done, then
> > it'll become almost outgoing traffic like before (unless there's a postcopy
> > afterwards).
> 
> RFCv1 now sent on qemu list:
> 
> https://lore.kernel.org/all/20261207191644.1521268-1-peterx@redhat.com/

Thanks!  So, based on that patchset, here's an example for the platform
independent part of 'direct negotiation', like we might use for SNP.
The trees (just one patch each, just for discussion) are at:

https://git.kernel.org/pub/scm/linux/kernel/git/sergeh/qemu.git/log/?h=2026-12-14/qemu-mig-handshake
and
https://git.kernel.org/pub/scm/linux/kernel/git/sergeh/linux.git/log/?h=2026-12-14/qemu-mig-handshake

The kernel patch implements a dummy stub driver to test any number of
steps ending in success or failure.  The qemu patch loops over calls to
the KVM_MIGRATE_NEGOTIATE ioctl until the kernel says negotiation has
completed.

To test, first configure the kvm negotiation stub:

echo "5 pass" | sudo tee /sys/kernel/debug/kvm/migrate_negotiate

Start the destination:
/tmp/qbuild/qemu-system-x86_64 -accel kvm -m 512 -display none \
    -monitor stdio -incoming defer \
    -trace mig_handshake_negotiate -trace 'mig_handshake_msg_*'

(qemu) migrate_set_parameter handshake on
(qemu) migrate_set_parameter negotiate on
(qemu) migrate_incoming unix:/tmp/mig.sock

Star the source:
/tmp/qbuild/qemu-system-x86_64 -accel kvm -m 512 -display none \
    -monitor stdio \
    -trace mig_handshake_negotiate -trace 'mig_handshake_msg_*'

(qemu) migrate_set_parameter handshake on
(qemu) migrate_set_parameter negotiate on
(qemu) migrate unix:/tmp/mig.sock
(qemu) info migrate

Main point is that for the most part all of the platform dependent
negotiation code, number of steps, etc, is abstracted away from
qemu.

-serge
